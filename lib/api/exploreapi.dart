import 'package:dio/dio.dart';
import 'package:planora/api/loginapi.dart';

class Apiexpolore {
  static final Dio _dio = Dio(
    BaseOptions(
      
    ),
  );


  Future<List<Map<String, dynamic>>> getExploreData() async {
    try {
      final response = await _dio.post(
      '$baseUrl/bhh/',
        data: {},   
      );

      if (response.statusCode == 200) {
        final data = response.data;

        if (data is List) {
          return List<Map<String, dynamic>>.from(
              data.map((item) => Map<String, dynamic>.from(item)));
        } else {
          throw Exception('Unexpected response format');
        }
      } else {
        throw Exception('Failed with status: ${response.statusCode}');
      }
    } on DioError catch (e) {
      throw Exception('Dio error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
