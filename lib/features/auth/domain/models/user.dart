class AppUser {
  final String id;
  final String phoneNumber;
  final String displayName;
  final String photoUrl;
  final bool isRegistered;

  AppUser({
    required this.id,
    required this.phoneNumber,
    required this.displayName,
    required this.photoUrl,
    required this.isRegistered,
  });

  AppUser copyWith({
    String? id,
    String? phoneNumber,
    String? displayName,
    String? photoUrl,
    bool? isRegistered,
  }) {
    return AppUser(
      id: id ?? this.id,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      isRegistered: isRegistered ?? this.isRegistered,
    );
  }
}
