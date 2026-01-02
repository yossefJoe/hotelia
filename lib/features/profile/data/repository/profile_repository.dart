import 'package:flutter/material.dart';

import '../../../auth/data/models/user_model.dart';
import '../../../home/data/models/hotel_model.dart';
import '../local/profile_local_datasource.dart';

class ProfileRepository  {
  final ProfileLocalDataSource dataSource = ProfileLocalDataSource();


  Future<void> saveThemeMode(ThemeMode mode) {
    return dataSource.saveThemeMode(mode);
  }

  Future<ThemeMode> getThemeMode() {
    return dataSource.getThemeMode();
  }
  Future<void> saveLocale( Locale locale) {
    return dataSource.saveLocale( locale);
  }

  Future<Locale> getLocale() {
    return dataSource.getLocale();
  }

  Future<void> addOrRemoveFavourite(HotelModel hotel, {int userId = 1}) {
    return dataSource.addOrRemoveFavourite(hotel, userId: userId);
  }

  Future<bool> isFavourite(String hotelKey) {
    return dataSource.isFavourite(hotelKey);
  }

  Future<List<HotelModel>> getFavourites({int userId = 1}) {
    return dataSource.getFavourites(userId: userId);
  }

  Future<UserModel?> getUserData(String email) {
    return dataSource.getUserData(email);
  }
  

  Future<void> updateProfile(UserModel updatedUser) {
    return dataSource.updateUser(updatedUser);
  }

  
}
