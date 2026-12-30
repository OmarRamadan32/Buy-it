import 'package:api_auth_test/core/constants/api_endpoints.dart';
import 'package:api_auth_test/core/constants/constants.dart';
import 'package:api_auth_test/core/network/dio_service.dart';
import 'package:api_auth_test/core/storage/token_storage.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  static const _retryMarker = 'auth_interceptor_retry';

  final Dio dio;
  final TokenStorage tokenStorage;

  AuthInterceptor({required this.dio, required this.tokenStorage});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await tokenStorage.getAccessToken();

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // if the exception was not caused by a 401 status code, pass it
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }
    // if the request was meant to refresh the access token, pass it so we don't get stuck in a loop
    final requestOptions = err.requestOptions;
    if (requestOptions.path.endsWith('/refresh') ||
        requestOptions.path == 'refresh') {
      return handler.next(err);
    }
    // if we already retried once, clear tokens and pass
    if (requestOptions.extra[_retryMarker] == true) {
      await tokenStorage.clearTokens();
      return handler.next(err);
    }

    late final String? newAccessToken;
    try {
      newAccessToken = await _refreshAccessToken();
    } catch (_) {
      await tokenStorage.clearTokens();
      return handler.next(err);
    }
    // if there is no new access token, clear tokens and pass
    if (newAccessToken == null || newAccessToken.isEmpty) {
      await tokenStorage.clearTokens();
      return handler.next(err);
    }
    // update the requestOprions with the new access token and retry marker
    requestOptions
      ..headers['Authorization'] = 'Bearer $newAccessToken'
      ..extra[_retryMarker] = true;

    try {
      // make a new request with the updated options (new access token)
      final response = await dio.fetch(requestOptions);
      return handler.resolve(response);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    }
  }

  Future<String?> _refreshAccessToken() async {
    final refreshToken = await tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    final Dio newDio = Dio(BaseOptions(baseUrl: DioService.baseUrl));
    final response = await newDio.post(
      ApiEndpoints.refreshEndPoint,
      data: {AppKeys.refreshKey: refreshToken, "expiresInMins": 5},
    );

    final responseData = response.data;
    final accessToken = responseData[AppKeys.accessKey];

    await tokenStorage.saveAccessToken(accessToken);

    final newRefreshToken = responseData[AppKeys.refreshKey];
    if (newRefreshToken is String && newRefreshToken.isNotEmpty) {
      await tokenStorage.saveRefreshToken(newRefreshToken);
    }

    return accessToken;
  }
}
