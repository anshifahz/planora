import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:planora/api/loginapi.dart';
import 'package:planora/packagestore.dart';

final Dio dio = Dio();

/// Fetch list of all packages
Future<List<dynamic>> fetchPackages() async {
  try {
    final response = await dio.get('$baseUrl/package/');

    print(response.data);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to load packages');
    }
  } catch (e) {
    throw Exception('Dio error: $e');
  }
}

/// Confirm booking for a selected package
Future<dynamic> postconfirm(
  BuildContext context,
  int packageId,
  String date,
) async {
  try {
    final response = await dio.post(
      '$baseUrl/packageBooking/$loginid',
      data: {
        'PACKAGEID': packageId,
        'date': date,
      },
    );

    print('Booking response: ${response.data}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(' Booking confirmed successfully!')),
      );
      return response.data;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' Booking failed: ${response.statusCode}')),
      );
      throw Exception('Failed to confirm booking');
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e')),
    );
    throw Exception('Dio error: $e');
  }
}
