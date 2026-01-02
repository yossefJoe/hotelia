import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hotelia/features/auth/presentation/view/pages/signup_screen.dart';
import 'package:hotelia/features/auth/presentation/view/pages/verify_email_screen.dart';
import 'package:hotelia/features/home/presentation/view/pages/hotel_booking_screen.dart';
import 'package:hotelia/features/onboarding/pages/onnoarding_screen.dart';
import 'package:hotelia/features/profile/presentation/view/pages/edit_profile_screen.dart';
import 'package:hotelia/features/profile/presentation/view/pages/favourites_page.dart';
import 'package:hotelia/splash_screen.dart';
import '../../features/auth/data/models/user_model.dart';
import '../../features/auth/presentation/view/pages/login_screen.dart';
import '../../features/home/data/models/hotel_model.dart';
import '../../features/home/presentation/view/pages/hotel_details_screen.dart';
import '../../features/layout/presentation/view/pages/layout_screen.dart';
import '../../injection/service_locator.dart';
import '../constants/app_routes.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

class RoutesManager {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.inital,
    observers: [routeObserver],
    navigatorKey: sl<GlobalKey<NavigatorState>>(),
    routes: [
      GoRoute(
        path: AppRoutes.inital,
        builder: (context, state) => const SplashScreen(),
        // HelperMethods.initalScreen(),
      ),

      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnnoardingScreen(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const SingUpScreen(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final user = data["user"] as UserModel;
          final otp = data["otp"] as String;
          return VerifyEmailScreen(otp: otp, user: user);
        },
        // HelperMethods.initalScreen(),
      ),

      GoRoute(
        path: AppRoutes.layout,
        builder: (context, state) => LayoutScreen(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.hotelDetails,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final hotel = data["hotel"] as HotelModel;
          return HotelDetailsScreen(hotel: hotel);
        },
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.hotelBooking,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final hotel = data["hotel"] as HotelModel;
          return HotelBookingScreen(
            title: hotel.name ?? "",
            url: hotel.url ?? "",
          );
        },
        // HelperMethods.initalScreen(),
      ),

      GoRoute(
        path: AppRoutes.favourites,
        builder: (context, state) => FavouritesPage(),
        // HelperMethods.initalScreen(),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) => EditProfileScreen(),
        // HelperMethods.initalScreen(),
      ),

      // GoRoute(

      //   path: AppRoutes.inital,
      //   builder: (context, state) =>  HomeScreen(),
      //   // HelperMethods.initalScreen(),
      // ),
      // GoRoute(

      //   path: AppRoutes.inital,
      //   builder: (context, state) =>  HomeScreen(),
      //   // HelperMethods.initalScreen(),
      // ),

      //     GoRoute(
      //       path: AppRoutes.orderInfo,
      //       pageBuilder: (context, state) {
      //         final data = state.extra as Map<String, dynamic>;
      //         final order = data["order"] as OrderModel;
      //         final fromMakingOrder = data["fromMakingOrder"] as bool?;
      //         return ScaleTransitionPage(
      //           child: OrderInfoScreen(
      //               orderParams: order, fromMakingOrder: fromMakingOrder),

      //         );
      //       },
      //     ),
    ],
  );
}
