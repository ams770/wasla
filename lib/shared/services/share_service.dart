import 'package:flutter/services.dart';

class ShareService {
  static Future<void> shareRoomLink({
    required String roomId,
    String? password,
  }) async {
    final baseUrl = "https://wasla.app/chat/$roomId";
    final text = password != null
        ? "Join my FireChat room!\nLink: $baseUrl\nPassword: $password"
        : "Join my FireChat room!\nLink: $baseUrl";

    await Clipboard.setData(ClipboardData(text: text));
  }
}
