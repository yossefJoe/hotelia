import 'package:google_sign_in/google_sign_in.dart';

import '../utils/helpers/toast_helper.dart';

class GoogleAuthService {
  // --- Singleton ---
  GoogleAuthService._privateConstructor();
  static final GoogleAuthService instance =
      GoogleAuthService._privateConstructor();

  // --- Google sign-in object ---
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  GoogleSignInAccount? _currentUser;

  // Getter
  GoogleSignInAccount? get currentUser => _currentUser;

  /// --------------------------
  /// Sign in with Google
  /// --------------------------
  Future<GoogleSignInAccount?> signIn() async {
    try {
      final user = await _googleSignIn.signIn();
      _currentUser = user;
      return user;
    } catch (e) {
      await _googleSignIn.disconnect();
      print('Google Sign-In Error: $e');
      return null;
    }
  }

  /// --------------------------
  /// Sign out
  /// --------------------------
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _googleSignIn.disconnect();

      _currentUser = null;
    } catch (e) {
      print('Google Sign-Out Error: $e');
    }
  }

  /// --------------------------
  /// Get user info
  /// --------------------------
  Map<String, dynamic>? getUserData() {
    if (_currentUser == null) return null;

    return {
      "id": _currentUser!.id,
      "email": _currentUser!.email,
      "name": _currentUser!.displayName,
      "photoUrl": _currentUser!.photoUrl,
    };
  }
}
