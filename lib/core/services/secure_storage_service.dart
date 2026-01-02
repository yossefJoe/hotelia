import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../injection/service_locator.dart';

class SecureStorageService {
  static FlutterSecureStorage get _storage => sl<FlutterSecureStorage>();

  static Future<void> write(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> read(String key) async {
    return await _storage.read(key: key);
  }

  static Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  static Future<void> clear() async {
    await _storage.deleteAll();
  }

  static Future<bool> contains(String key) async {
    return await _storage.containsKey(key: key);
  }
}
