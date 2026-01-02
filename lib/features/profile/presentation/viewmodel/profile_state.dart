import 'package:flutter/material.dart';

import '../../../home/data/models/hotel_model.dart';

class ProfileState {
  final ThemeMode themeMode;
  final Locale locale;
  final List<HotelModel> favourites;
  final bool isUpdatingProfile;

  ProfileState({
    required this.themeMode,
    required this.locale,
    required this.favourites,
    this.isUpdatingProfile = false,
  });

  ProfileState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    List<HotelModel>? favourites,
    bool? isUpdatingProfile,
  }) {
    return ProfileState(
        themeMode: themeMode ?? this.themeMode,
        locale: locale ?? this.locale,
      favourites: favourites ?? this.favourites,
      isUpdatingProfile: isUpdatingProfile ?? this.isUpdatingProfile,
    );
  }
}
