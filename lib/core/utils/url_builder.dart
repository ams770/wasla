abstract final class UrlBuilder {
  /// Builds the join link for a room using its ID.
  static String buildRoomLink(String roomId) {
    return 'https://wasla.app/chat/$roomId';
  }
}
