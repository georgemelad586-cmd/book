import 'package:bookstore/core/networking/dio_helper.dart';

class AuthRepo {
  static Future<bool> login({required String email, required String password}) async {
    try {
      final response = await DioHelper.dio!.post(
        'login',
        data: {
          "email": email,
          "password": password,
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
