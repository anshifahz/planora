import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:planora/api/loginapi.dart';

// class HotelApi {
  final Dio dio = Dio();
  

  Future<List<dynamic>>fetchHotels() async {
    try {
    final response = await dio.get(
       '$baseUrl/hotel/',
        
      );
      print(response.data);

      if (response.statusCode == 200 || response.statusCode==201) {
    
       return response.data;
       

      } else {
        throw Exception('Failed to load hotel');
      }
    } catch (e) {
      throw Exception('Dio error: $e');
    }
  }
Future<List<dynamic>>fetchbooking( context) async {
    try {
    final response = await dio.post(
       '$baseUrl/HotelBooking/$loginid',
        
      );
      print(response.data);

      if (response.statusCode == 200 || response.statusCode==201) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('confirmed')));
    
       return response.data;
       

      } else {
        throw Exception('Failed to load hotel');
      }
    } catch (e) {
      throw Exception('Dio error: $e');
    }
  }

