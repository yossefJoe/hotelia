import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hotelia/features/auth/data/models/user_model.dart';
import 'core/utils/helpers/easy_loading_helper.dart';
import 'injection/service_locator.dart';
import 'myapp.dart';

void main() async {
  await GetStorage.init();
  init();
  // String? token = await TokenService.getUserToken();
  // print("token: $token");
  WidgetsFlutterBinding.ensureInitialized();

  AppEasyLoading.config();
  runApp(ProviderScope(child: const MyApp()));
}

UserModel? globalUser;
