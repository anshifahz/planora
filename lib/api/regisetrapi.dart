// lib/api/api_register.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:planora/api/loginapi.dart';
import 'package:planora/cslogin.dart';

class ApiRegister {
  final Dio dio = Dio();

  Future<bool> registerUser(context,{
    
    required String Email,
    required String firstName,
  
    required String password,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl/registration/',
        data: {
          'Email': Email,
          'FullName': firstName,
          'username': Email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
        print('Registration successful: ${response.data}');
        return true;
      } else {
        print(' Server error: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print(' Error registering user: $e');
      return false;
    }
  }
}
