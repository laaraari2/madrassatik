import 'package:dio/dio.dart';

class ApiClient {

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.nawat.ma/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

}