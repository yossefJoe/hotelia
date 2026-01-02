import 'package:flutter_riverpod/legacy.dart';
import '../../../../core/global_imports.dart';
import '../../../../main.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../home/data/models/hotel_model.dart';
import '../../data/repository/profile_repository.dart';
import 'profile_state.dart';

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => sl<ProfileRepository>(),
);

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository repository;

  ProfileNotifier(this.repository)
    : super(
        ProfileState(
          themeMode: ThemeMode.light,
          locale: Locale('en'),
          favourites: [],
        ),
      ) {
    _init();
  }

  Future<void> _init() async {
    final theme = await repository.getThemeMode();
    final locale = await repository.getLocale();
    final favs = await repository.getFavourites();
    state = state.copyWith(themeMode: theme, locale: locale, favourites: favs);
  }

  Future<void> toggleTheme() async {
    final newTheme =
        state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    state = state.copyWith(themeMode: newTheme);
    await repository.saveThemeMode(newTheme);
  }

  Future<void> toggleLocale() async {
    final newLocale =
        state.locale == Locale('en') ? Locale('ar') : Locale('en');
    state = state.copyWith(locale: newLocale);
    await repository.saveLocale(newLocale);
  }

  // ------------------ Favourites -------------------
  Future<void> toggleFavourite(HotelModel hotel) async {
    await repository.addOrRemoveFavourite(hotel);
    final favs = await repository.getFavourites();
    state = state.copyWith(favourites: favs);
  }

  bool isFavourite(String key) {
    return state.favourites.any((h) => h.key == key);
  }

  Future<void> updateProfile(UserModel updatedUser) async {
    try {
      state = state.copyWith(isUpdatingProfile: true);

      Apptoast.showInfo("Updating profile...");

      await repository.updateProfile(updatedUser);

      final user = await repository.getUserData(updatedUser.email);
      if (user != null) {
        globalUser = user;
        Apptoast.showSuccess("Profile updated successfully");
      } else {
        Apptoast.showError("Failed to fetch updated profile");
      }
    } catch (e) {
      Apptoast.showError("Failed to update profile");
    } finally {
      state = state.copyWith(isUpdatingProfile: false);
    }
  }
}
