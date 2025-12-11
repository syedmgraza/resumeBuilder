import 'package:dio/dio.dart';
import '../model/user_model.dart';

class ApiService {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://expressjs-api-resume-random.onrender.com',
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<UserModel?> getResumeData() async {
    try {
      final res = await dio.get('/resume?name=test-name');

      if (res.statusCode == 200) {
        return UserModel.fromJson(res.data);
      }
    } on DioException catch (e) {
      print("Dio Error: ${e.message}");
    } catch (e) {
      print("General Error: $e");
    }

    return null;
  }
}
