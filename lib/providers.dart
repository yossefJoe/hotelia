
import 'core/global_imports.dart';
import 'features/auth/data/models/user_model.dart';
import 'features/auth/presentation/viewmodel/auth_notifier.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'features/home/data/models/hotel_model.dart';
import 'features/home/presentation/viewmodel/home_notifier.dart';
import 'features/profile/presentation/viewmodel/profile_notifier.dart';
import 'features/profile/presentation/viewmodel/profile_state.dart';

final authProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>(
      (ref) => AuthNotifier(ref.read(authRepositoryProvider)),
    );


final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(ref.read(profileRepositoryProvider)),
);


final homeNotifierProvider =
    AsyncNotifierProvider<HomeNotifier, List<HotelModel>>(
  HomeNotifier.new,
);

