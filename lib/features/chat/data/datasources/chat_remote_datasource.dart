import 'package:dio/dio.dart';

/// Remote data source that calls the FastAPI `/api/chat` endpoint.
class ChatRemoteDatasource {
  final Dio _dio;

  ChatRemoteDatasource(this._dio);

  /// Posts [message] to the backend and returns the AI reply string.
  ///
  /// Throws [DioException] on network/server errors.
  Future<String> sendMessage(String message) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/api/chat',
      data: {'message': message},
    );

    final data = response.data;
    if (data == null || !data.containsKey('reply')) {
      throw FormatException('Unexpected API response: $data');
    }

    return data['reply'] as String;
  }
}
