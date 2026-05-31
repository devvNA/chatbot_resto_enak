/// Abstract repository interface for chat operations.
///
/// Implemented in the data layer — domain must not depend on Dio or Flutter.
abstract class ChatRepository {
  /// Sends [message] to the backend and returns the AI reply text.
  Future<String> sendMessage(String message);
}
