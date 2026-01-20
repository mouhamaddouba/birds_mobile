class BaseResponse<T> {
  final bool isSuccess;
  final String message;
  final T? data;

  BaseResponse({
    required this.isSuccess,
    required this.message,
    this.data,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return BaseResponse(
      isSuccess: json['isSuccess'],
      message: json['message'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson(Map<String, dynamic> Function(T) toJsonT) {
    return {
      'isSuccess': isSuccess,
      'message': message,
      'data': data != null ? toJsonT(data!) : null,
    };
  }
}
