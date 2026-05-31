import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';

/// Concrete [ChatRepository] backed by the remote API datasource.
class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDatasource _remoteDatasource;

  ChatRepositoryImpl(this._remoteDatasource);

  @override
  Future<String> sendMessage(String message) {
    return _remoteDatasource.sendMessage(message);
  }
}
