import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../errors/app_exception.dart';
import '../../services/token_storage_service.dart';

typedef JsonParser<T> = T Function(dynamic json);

class ApiClient {
  ApiClient(this._tokenStorage)
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConstants.baseUrl,
            connectTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(seconds: 20),
            sendTimeout: const Duration(seconds: 20),
            headers: const {
              Headers.contentTypeHeader: Headers.jsonContentType,
            },
          ),
        ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _tokenStorage.readToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  final TokenStorageService _tokenStorage;
  final Dio _dio;

  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required JsonParser<T> parser,
  }) async {
    return _send(() => _dio.get<dynamic>(
          path,
          queryParameters: queryParameters,
        ), parser);
  }

  Future<T> post<T>(
    String path, {
    Object? body,
    required JsonParser<T> parser,
  }) async {
    return _send(() => _dio.post<dynamic>(path, data: body), parser);
  }

  Future<T> delete<T>(
    String path, {
    Object? body,
    required JsonParser<T> parser,
  }) async {
    return _send(() => _dio.delete<dynamic>(path, data: body), parser);
  }

  Future<T> _send<T>(
    Future<Response<dynamic>> Function() request,
    JsonParser<T> parser,
  ) async {
    try {
      final response = await request();
      return parser(response.data);
    } on DioException catch (error) {
      throw AppException(
        _messageForDioException(error),
        statusCode: error.response?.statusCode,
        cause: error,
      );
    } on AppException {
      rethrow;
    } catch (error) {
      throw AppException('Unexpected app error.', cause: error);
    }
  }

  String _messageForDioException(DioException error) {
    final statusCode = error.response?.statusCode;
    if (statusCode == 401) {
      return 'Your session has expired. Please login again.';
    }
    if (statusCode == 403) {
      return 'You do not have permission to perform this action.';
    }
    if (statusCode != null && statusCode >= 500) {
      return 'The server is unavailable. Please try again later.';
    }
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return 'The request timed out. Please check your connection.';
    }
    return 'Network request failed.';
  }
}

