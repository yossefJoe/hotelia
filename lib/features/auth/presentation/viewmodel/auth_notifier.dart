import 'package:hotelia/core/global_imports.dart';
import 'package:hotelia/core/utils/helpers/easy_loading_helper.dart';
import 'package:hotelia/main.dart';
import '../../data/models/user_model.dart';
import '../../data/repository/auth_repository.dart';
import 'package:flutter_riverpod/legacy.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => sl<AuthRepository>(),
);

class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final AuthRepository repository;

  AuthNotifier(this.repository) : super(const AsyncValue.data(null));

  bool isLoginLoading = false;
  bool isGoogleLoading = false;
  bool isUserDataLoading = false;

  Future<void> register(UserModel user) async {
    try {
      state = const AsyncValue.loading();

      final result = await repository.register(user);

      state = AsyncValue.data(result);
      AppNavaigation.goToHome();
      Apptoast.showSuccess("Email verified");
      SecureStorageService.write("email", user.email);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      Apptoast.showError(e.toString());
    }
  }

  Future<void> login(String email, String password) async {
    try {
      isLoginLoading = true;
      state = const AsyncValue.loading();
      final user = await repository.login(email, password);
      if (user != null) {
        state = AsyncValue.data(user);
        AppNavaigation.goToHome();
        Apptoast.showSuccess("Login Success");
        SecureStorageService.write("email", email);
      } else {
        state = AsyncValue.error("Invalid email or password", StackTrace.empty);
      }
    } finally {
      isLoginLoading = false;
    }
  }

  Future<void> logout() async {
    await repository.logout();
    state = const AsyncValue.data(null);
  }

  Future<void> changePassword(String email, String newPass) async {
    await repository.changePassword(email, newPass);
  }

  Future<void> getUserData() async {
    try {
      isUserDataLoading = true;
      String? email = await SecureStorageService.read("email");
      if (email == null || email.isEmpty) {
        state = const AsyncValue.data(null);
        return;
      }
      final user = await repository.getUserData(email);
      if (user != null) {
        state = AsyncValue.data(user);
        globalUser = user;
      } else {
        state = const AsyncValue.data(null);
      }
    } finally {
      isUserDataLoading = false;
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      isGoogleLoading = true;
      AppEasyLoading.showLoading();
      UserModel? user = await repository.loginWithGoogle();
      state = AsyncValue.data(user);
      AppEasyLoading.dismiss();
      AppNavaigation.goToHome();
      Apptoast.showSuccess("Login Success");
      SecureStorageService.write("email", user.email);
    } finally {
      isGoogleLoading = false;
    }
  }
}
