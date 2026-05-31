import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/dio_provider.dart';
import '../data/datasources/chat_remote_datasource.dart';
import '../data/repositories/chat_repository_impl.dart';
import '../domain/entities/message.dart';
import '../domain/repositories/chat_repository.dart';
import 'chat_state.dart';

/// Provides the [ChatRepository] singleton wired through the Dio provider.
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final datasource = ChatRemoteDatasource(dio);
  return ChatRepositoryImpl(datasource);
});

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final repository = ref.watch(chatRepositoryProvider);
  return ChatNotifier(repository);
});

class ChatNotifier extends StateNotifier<ChatState> {
  final ChatRepository _repository;

  ChatNotifier(this._repository) : super(const ChatState());

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      createdAt: DateTime.now(),
    );

    // Add user message, clear previous error, set typing
    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isTyping: true,
      errorMessage: null,
    );

    try {
      final reply = await _repository.sendMessage(text);

      final aiMessage = Message(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: reply,
        isUser: false,
        createdAt: DateTime.now(),
      );

      state = state.copyWith(
        messages: [...state.messages, aiMessage],
        isTyping: false,
      );
    } on DioException catch (e) {
      final errorText = _mapDioError(e);
      state = state.copyWith(
        isTyping: false,
        errorMessage: errorText,
      );
    } on Exception catch (_) {
      state = state.copyWith(
        isTyping: false,
        errorMessage: 'Terjadi kesalahan. Silakan coba lagi.',
      );
    }
  }

  String _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Koneksi timeout. Pastikan server berjalan dan coba lagi.';
      case DioExceptionType.connectionError:
        return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 0;
        if (statusCode >= 500) {
          return 'Server sedang bermasalah. Silakan coba lagi nanti.';
        }
        return 'Request gagal (status $statusCode). Silakan coba lagi.';
      default:
        return 'Terjadi kesalahan jaringan. Silakan coba lagi.';
    }
  }

  void clearChat() {
    state = const ChatState();
  }
}
