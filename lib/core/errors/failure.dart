abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'لا يوجد اتصال بالإنترنت، تحقق من الشبكة وحاول مرة أخرى.',
    super.statusCode,
  });
}

class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'استغرق الطلب وقتًا أطول من المعتاد، حاول مرة أخرى.',
    super.statusCode,
  });
}
class AuthorizationFailure extends Failure {
  const AuthorizationFailure({
    required super.message,
    super.statusCode,
  });
}

class ClientFailure extends Failure {
  const ClientFailure({
    required super.message,
    super.statusCode,
  });
}

class RateLimitFailure extends Failure {
  const RateLimitFailure({
    super.message = 'تم إرسال طلبات كثيرة، انتظر قليلًا ثم حاول مرة أخرى.',
    super.statusCode = 429,
  });
}

class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'حدث خطأ في السيرفر، حاول مرة أخرى لاحقًا.',
    super.statusCode,
  });
}

class DataParsingFailure extends Failure {
  const DataParsingFailure({
    super.message = 'تعذر قراءة البيانات المستلمة من السيرفر.',
    super.statusCode,
  });
}
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'تعذر الوصول إلى البيانات المحفوظة محليًا.',
    super.statusCode,
  });
}


class CancelFailure extends Failure {
  const CancelFailure({
    super.message = 'تم إلغاء الطلب.',
    super.statusCode,
  });
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    super.message = 'حدث خطأ غير متوقع، حاول مرة أخرى.',
    super.statusCode,
  });
}