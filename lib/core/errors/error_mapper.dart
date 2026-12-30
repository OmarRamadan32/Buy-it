import 'package:api_auth_test/core/errors/failure.dart';
import 'package:dio/dio.dart';

class ErrorMapper {
  // turn data into String
  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final msg = data['message'] ?? data['error'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return null;
  }

  // if Exception is Dio type
  static Failure _handleDioType(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();

      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return const NetworkFailure();

      case DioExceptionType.cancel:
        return const CancelFailure();

      case DioExceptionType.unknown:
        return const UnexpectedFailure(message: 'خطأ غير متوقع');

      case DioExceptionType.badResponse:
        return _handleStatusCode(
          statusCode: error.response?.statusCode,
          data: error.response?.data,
        );

      default:
        return const UnexpectedFailure();
    }
  }

  static Failure _handleStatusCode({required int? statusCode, dynamic data}) {
    final serverMessage = _extractMessage(data);

    if (statusCode == 401 || statusCode == 403) {
      return AuthorizationFailure(
        statusCode: statusCode,
        message: serverMessage ?? 'مشكلة في الصلاحيات أو تسجيل الدخول.',
      );
    }

    if (statusCode == 400 ||
        statusCode == 404 ||
        statusCode == 409 ||
        statusCode == 422) {
      return ClientFailure(
        statusCode: statusCode,
        message: serverMessage ?? 'البيانات أو الطلب غير صحيح.',
      );
    }

    if (statusCode == 429) {
      return RateLimitFailure(
        message: serverMessage ?? 'طلبات كتيرة، حاول بعد شوية.',
      );
    }

    if (statusCode != null && statusCode >= 500) {
      return ServerFailure(
        statusCode: statusCode,
        message: serverMessage ?? 'مشكلة من السيرفر.',
      );
    }

    return UnexpectedFailure(
      statusCode: statusCode,
      message: serverMessage ?? 'حدث خطأ غير متوقع.',
    );
  }

  // what we called
  static Failure mapErrorToFailure(Object error) {
    if (error is DioException) return _handleDioType(error);
    if (error is FormatException || error is TypeError) {
      return const DataParsingFailure();
    }
    return const UnexpectedFailure();
  }
}
