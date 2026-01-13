import 'package:dio/dio.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: Duration(seconds: 10),

      receiveTimeout: Duration(seconds: 20),
    ),
  );

  // Expose Dio instance
  Dio get dio => _dio;
}
