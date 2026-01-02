import 'package:flutter/material.dart';
import '../constants/app_keys.dart';
import 'secure_storage_service.dart';

class TokenService {
  TokenService._(); 

  static Future<String?> getUserToken() async {
    try {
      final token = await SecureStorageService.read(AppKeys.token);
      return token ;
    } catch (e) {
      debugPrint("Error reading user token: $e");
      return '';
    }
  }

 
}
