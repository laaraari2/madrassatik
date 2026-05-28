import 'package:dio/dio.dart';

import '../../../core/api/api_client.dart';

class AuthService {

  final Dio dio = ApiClient().dio;

  Future<Response> login({
    required String email,
    required String password,
  }) async {

    return await dio.post(
      'login',
      data: {
        "email": email,
        "password": password,
      },
    );

  }

}