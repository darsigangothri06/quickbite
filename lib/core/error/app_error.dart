class AppError implements Exception {
  final String layer;
  final String code;
  final String message;
  final AppError? cause;
  final StackTrace? stackTrace;

  const AppError(
    this.layer,
    this.code,
    this.message, {
    this.cause,
    this.stackTrace,
  });

  AppError wrap(String newLayer, String newCode) =>
      AppError(newLayer, newCode, message, cause: this);

  AppError get root => cause?.root ?? this;

  @override
  String toString() => 'AppError[$layer/$code]: $message';
}
