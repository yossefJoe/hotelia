import 'package:hotelia/features/auth/data/models/user_model.dart';

import '../../../../core/services/sqflite_service.dart';

class AuthLocalDataSource {
  static const String table = "users";

  Future<UserModel> registerUser(UserModel user) async {
  final id = await DatabaseHelper.instance.insert(table, user.toMap());
  return user.copyWith(id: id);
}


  Future<UserModel?> loginUser(String email, String password) async {
    final db = await DatabaseHelper.instance.database;

    final res = await db.query(
      table,
      where: "email = ? AND password = ?",
      whereArgs: [email, password],
      limit: 1,
    );

    if (res.isNotEmpty) {
      return UserModel.fromMap(res.first);
    } else {
      return null;
    }
  }

  Future<bool> userExists(String email) async {
    final db = await DatabaseHelper.instance.database;

    final res = await db.query(
      table,
      where: "email = ?",
      whereArgs: [email],
    );

    return res.isNotEmpty;
  }

  Future<int> changePassword(String email, String newPassword) async {
    final db = await DatabaseHelper.instance.database;

    return await db.update(
      table,
      {"password": newPassword},
      where: "email = ?",
      whereArgs: [email],
    );
  }

  Future<void> logout() async {
    final db = await DatabaseHelper.instance.database;
    await db.delete("logged_user");
  }

  Future<UserModel?> getUserByEmail(String email) async {
  final db = await DatabaseHelper.instance.database;

  final res = await db.query(
    table,
    where: "email = ?",
    whereArgs: [email],
    limit: 1,
  );

  if (res.isNotEmpty) {
    return UserModel.fromMap(res.first);
  } else {
    return null;
  }
}

}
