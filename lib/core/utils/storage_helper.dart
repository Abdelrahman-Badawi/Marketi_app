import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageHelper {
  final storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );
  Future saveToken(String token) async {
    await storage.write(key: 'token', value: token);
  }

  Future getToken() async {
    return await storage.read(key: 'token');
  }

  Future removeToken() async {
    await storage.delete(key: 'token');
  }

  Future clearAll() async {
    await storage.deleteAll();
  }
}
