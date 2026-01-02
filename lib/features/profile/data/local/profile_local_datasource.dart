import 'package:hotelia/core/constants/app_keys.dart';
import 'package:hotelia/core/global_imports.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/services/sqflite_service.dart';
import '../../../auth/data/local/auth_local_datasource.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../home/data/models/hotel_model.dart';


class ProfileLocalDataSource {
  ProfileLocalDataSource();
     static const String table = 'favourites';

   String themeKey = AppKeys.appTheme;
   String localeKey = AppKeys.appLanguage;

  Future<void> saveThemeMode(ThemeMode mode) async {
    await SecureStorageService.write(themeKey, mode.index.toString());
  }

  Future<ThemeMode> getThemeMode() async {
    final index = await SecureStorageService.read(themeKey);
    return ThemeMode.values[int.tryParse(index ?? '') ?? ThemeMode.light.index];
  }
  Future<void> saveLocale(Locale locale) async {
    await SecureStorageService.write(localeKey, locale.languageCode);
  }


  Future<Locale> getLocale() async {
    final String? languageCode = await SecureStorageService.read(localeKey);
    return  Locale(languageCode ?? 'en');
  }


  Future<void> addOrRemoveFavourite(HotelModel hotel, {int userId = 1}) async {
    final db = await DatabaseHelper.instance.database;

    final exists = await isFavourite(hotel.key ?? '');
    if (exists) {
      await db.delete(
        table,
        where: 'hotel_key = ?',
        whereArgs: [hotel.key],
      );
    } else {
      await db.insert(
        table,
        hotel.toDbMap(userId),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  /// تحقق إذا الفندق موجود
  Future<bool> isFavourite(String hotelKey) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      table,
      where: 'hotel_key = ?',
      whereArgs: [hotelKey],
      limit: 1,
    );
    return result.isNotEmpty;
  }

  /// جلب كل المفضلة
  Future<List<HotelModel>> getFavourites({int userId = 1}) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      table,
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );

    return result.map((e) => HotelDbMapper.fromDbMap(e)).toList();
  }

  Future<void> updateUser(UserModel user) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      AuthLocalDataSource.table,
      user.toMap(),
      where: "email = ?",
      whereArgs: [user.email],
    );
  }

  // دالة لاسترجاع بيانات المستخدم حسب الايميل
  Future<UserModel?> getUserData(String email) async {
    final db = await DatabaseHelper.instance.database;
    final res = await db.query(
      AuthLocalDataSource.table,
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
