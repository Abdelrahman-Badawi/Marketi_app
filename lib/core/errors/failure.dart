

/// كلاس بيمثل أي فشل/خطأ في التطبيق
abstract class Failure  {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// خطأ عام (لو مش عارف نوعه بالظبط)
class GeneralFailure extends Failure {
  const GeneralFailure(String message) : super(message);
}

/// خطأ من السيرفر (API)
class ServerFailure extends Failure {
  const ServerFailure(String message) : super(message);
}

/// خطأ في الكاش / التخزين المحلي
class CacheFailure extends Failure {
  const CacheFailure(String message) : super(message);
}

/// خطأ في الانترنت (مثلا مفيش اتصال)
class NetworkFailure extends Failure {
  const NetworkFailure(String message) : super(message);
}
