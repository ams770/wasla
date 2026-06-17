const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();
const db = admin.firestore();

/**
 * Callable function to create a chat room.
 * Enforces a strict 3-active-room limit per user on the server.
 */
exports.createChatRoom = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError(
      "unauthenticated",
      "You must be logged in to create a chat room."
    );
  }

  const uid = context.auth.uid;
  const title = data.title;
  const accessType = data.accessType || "public";
  const password = data.password || null;
  const allowedPhoneNumbers = Array.isArray(data.allowedPhoneNumbers) ? data.allowedPhoneNumbers : [];

  if (!title || typeof title !== "string" || title.trim().isEmpty) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Chat title is required."
    );
  }

  return db.runTransaction(async (transaction) => {
    // 1. Enforce active room limit (max 3 rooms)
    const activeChatsQuery = db.collection("chats")
      .where("createdById", "==", uid)
      .where("status", "==", "active");
      
    const activeChatsSnapshot = await transaction.get(activeChatsQuery);
    if (activeChatsSnapshot.size >= 3) {
      throw new functions.https.HttpsError(
        "resource-exhausted",
        "You cannot create more than 3 active chats. Delete an existing chat to create a new one."
      );
    }

    // 2. Fetch the creator's profile data
    const userDocRef = db.collection("users").doc(uid);
    const userSnapshot = await transaction.get(userDocRef);
    if (!userSnapshot.exists) {
      throw new functions.https.HttpsError(
        "not-found",
        "Creator user profile not found in database."
      );
    }
    const userData = userSnapshot.data();

    // 3. Prepare the new room document
    const newRoomRef = db.collection("chats").doc();
    const roomId = newRoomRef.id;

    const chatRoomData = {
      id: roomId,
      title: title.trim(),
      createdById: uid,
      status: "active",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      members: {
        [uid]: {
          id: uid,
          name: userData.name || userData.displayName || "Anonymous",
          profileUrl: userData.profileUrl || userData.photoUrl || "",
          characterId: userData.characterId || 1,
          isTyping: false
        }
      },
      accessType: accessType,
      password: password,
      allowedPhoneNumbers: allowedPhoneNumbers,
      lastMessage: null
    };

    transaction.set(newRoomRef, chatRoomData);

    // 4. Create chat request invitations for invited phone numbers
    if (accessType === "phone" && allowedPhoneNumbers.length > 0) {
      for (const phone of allowedPhoneNumbers) {
        const requestRef = db.collection("chat_requests").doc();
        const requestData = {
          id: requestRef.id,
          roomId: roomId,
          roomName: title.trim(),
          senderId: uid,
          senderName: userData.name || userData.displayName || "Anonymous",
          senderPhone: userData.phoneNumber || "",
          targetPhone: phone,
          status: "pending",
          createdAt: admin.firestore.FieldValue.serverTimestamp()
        };
        transaction.set(requestRef, requestData);
      }
    }

    return { roomId: roomId };
  });
});

/**
 * Callable function to accept a chat request invitation.
 * Securely updates the request status and adds the member inside a transaction.
 */
exports.acceptChatRequest = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError(
      "unauthenticated",
      "You must be logged in to accept a chat request."
    );
  }

  const uid = context.auth.uid;
  const requestId = data.requestId;

  if (!requestId || typeof requestId !== "string") {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Request ID is required."
    );
  }

  return db.runTransaction(async (transaction) => {
    // 1. Fetch the request document
    const requestRef = db.collection("chat_requests").doc(requestId);
    const requestSnapshot = await transaction.get(requestRef);
    if (!requestSnapshot.exists) {
      throw new functions.https.HttpsError(
        "not-found",
        "Chat request invitation not found."
      );
    }

    const requestData = requestSnapshot.data();
    if (requestData.status !== "pending") {
      throw new functions.https.HttpsError(
        "failed-precondition",
        "This invitation request is no longer pending."
      );
    }

    // 2. Fetch target user profile
    const userDocRef = db.collection("users").doc(uid);
    const userSnapshot = await transaction.get(userDocRef);
    if (!userSnapshot.exists) {
      throw new functions.https.HttpsError(
        "not-found",
        "User profile not found."
      );
    }
    const userData = userSnapshot.data();

    // 3. Verify phone number match
    const authPhoneNumber = context.auth.token.phone_number;
    const userPhoneNumber = userData.phoneNumber;
    const targetPhone = requestData.targetPhone;

    if (targetPhone !== authPhoneNumber && targetPhone !== userPhoneNumber) {
      throw new functions.https.HttpsError(
        "permission-denied",
        "This invitation was not sent to your registered phone number."
      );
    }

    // 4. Fetch the chat room
    const chatRef = db.collection("chats").doc(requestData.roomId);
    const chatSnapshot = await transaction.get(chatRef);
    if (!chatSnapshot.exists) {
      throw new functions.https.HttpsError(
        "not-found",
        "Chat room associated with this request was not found."
      );
    }

    // 5. Update the request status and add the member in the chat room
    transaction.update(requestRef, { status: "approved" });

    const memberData = {
      id: uid,
      name: userData.name || userData.displayName || "Anonymous",
      profileUrl: userData.profileUrl || userData.photoUrl || "",
      characterId: userData.characterId || 1,
      isTyping: false
    };

    transaction.update(chatRef, {
      [`members.${uid}`]: memberData,
      updatedAt: admin.firestore.FieldValue.serverTimestamp()
    });

    return { roomId: requestData.roomId };
  });
});

/**
 * Firestore trigger to propagate user profile updates (name, profile image, characterId)
 * to all chats they are currently a member of.
 */
exports.onUserProfileUpdate = functions.firestore
  .document("users/{userId}")
  .onUpdate(async (change, context) => {
    const userId = context.params.userId;
    const beforeData = change.before.data() || {};
    const afterData = change.after.data() || {};

    // Check if fields actually changed to save writes
    const nameChanged = beforeData.name !== afterData.name;
    const photoChanged = beforeData.profileUrl !== afterData.profileUrl;
    const characterChanged = beforeData.characterId !== afterData.characterId;

    if (!nameChanged && !photoChanged && !characterChanged) {
      return null;
    }

    const chatsQuery = db.collection("chats")
      .where(`members.${userId}.id`, "==", userId);

    const chatsSnapshot = await chatsQuery.get();
    if (chatsSnapshot.empty) {
      return null;
    }

    const batch = db.batch();
    chatsSnapshot.forEach((doc) => {
      const memberFieldPath = `members.${userId}`;
      batch.update(doc.ref, {
        [`${memberFieldPath}.name`]: afterData.name || "Anonymous",
        [`${memberFieldPath}.profileUrl`]: afterData.profileUrl || "",
        [`${memberFieldPath}.characterId`]: afterData.characterId || 1,
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });
    });

    await batch.commit();
    return null;
  });
