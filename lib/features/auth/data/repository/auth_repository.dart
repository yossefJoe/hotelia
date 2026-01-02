import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/services/google_sign_in_service.dart';
import '../local/auth_local_datasource.dart';
import '../models/user_model.dart';

class AuthRepository {
  final AuthLocalDataSource local = AuthLocalDataSource();

  Future<UserModel> register(UserModel user) async {
    final exists = await local.userExists(user.email);

    if (exists) {
      throw Exception("User already exists");
    }

    return await local.registerUser(user);
  }

  Future<UserModel> loginWithGoogle() async {
    GoogleSignInAccount? account = await GoogleAuthService.instance.signIn();
    if (account == null) {
      throw Exception("User not found");
    }

    final exists = await local.userExists(account.email);

    if (exists) {
      final user = await local.loginUser(account.email, "");
      if (user == null) {
        throw Exception("Login failed");
      }
      return user; // non-null
    } else {
      final user = UserModel(
        id: int.tryParse(account.id),
        email: account.email,
        password: "",
        username: account.displayName ?? "",
        image: account.photoUrl ?? "",
      );
      return await local.registerUser(user);
    }
  }

  Future<UserModel?> login(String email, String password) {
    return local.loginUser(email, password);
  }

  Future<bool> userExists(String email) {
    return local.userExists(email);
  }

  Future<void> logout() {
    return local.logout();
  }

  Future<void> changePassword(String email, String newPassword) {
    return local.changePassword(email, newPassword);
  }

  Future<UserModel?> getUserData(String email) {
    return local.getUserByEmail(email);
  }
}
