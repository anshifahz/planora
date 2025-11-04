import 'package:dio/dio.dart';
import 'package:planora/api/loginapi.dart';

 
final Dio dio = Dio(BaseOptions(

  connectTimeout: const Duration(seconds: 10),
  receiveTimeout: const Duration(seconds: 10),
));

Future<List<Map<String, dynamic>>> fetchpackageHistory() async {
  try {
    final response = await dio.get(
      '$baseUrl/packageBooking/$loginid',
    );
    print(response.data);
    if (response.statusCode == 200) {
      List data = response.data;
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception('Failed to load booking history');
    }
  } on DioException catch (e) {
    throw Exception('Dio Error: ${e.message}');
  }
}
