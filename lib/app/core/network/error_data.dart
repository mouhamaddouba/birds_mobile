class AppError {
  final String propertyName;
  final List<String> errorMessages;

  AppError({
    required this.propertyName,
    required this.errorMessages,
  });

  factory AppError.fromJson(
    Map<String, dynamic> json,
  ) {
    final propertyName = json.keys.first;
    final messages = json.values.first as List<dynamic>;
    final errorMessages = messages
        .map(
          (element) => element.toString(),
        )
        .toList();

    return AppError(
      propertyName: propertyName,
      errorMessages: errorMessages,
    );
  }
}
