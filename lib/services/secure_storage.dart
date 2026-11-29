import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final storage = FlutterSecureStorage();

  Future<void> saveKey(String key) async {
    await storage.write(
      key: "login_key",
      value: key,
    );
  }

  Future<String?> getKey() async {
    String? savedKey = await storage.read(
      key: "login_key",
    );

    return savedKey;
  }

  Future<void> deleteKey() async {
    await storage.delete(
      key: "login_key",
    );
  }
}