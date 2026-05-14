import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../constants/app_constants.dart';

/// Singleton Dio client with pre-configured interceptors.
class DioClient {
  DioClient._();

  static final Dio instance = _buildDio();

  static Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept':       'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      _AuthInterceptor(),
      _LoggingInterceptor(),
    ]);

    return dio;
  }
}

/// Attaches Bearer token to every request.
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // TODO: read token from secure storage
    // final token = SecureStorage.read(StorageKeys.accessToken);
    // if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }
}

/// Pretty-prints requests and responses in debug builds.
class _LoggingInterceptor extends LogInterceptor {
  _LoggingInterceptor()
      : super(requestBody: true, responseBody: true, error: true);
}
