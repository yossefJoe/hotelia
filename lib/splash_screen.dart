import 'package:hotelia/core/global_imports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      chooseWhichPage();
    });
    super.initState();
  }

  void chooseWhichPage() async {
    String cachedemail = await SecureStorageService.read("email") ?? "";

    if (cachedemail.isNotEmpty) {
      AppNavaigation.push(AppRoutes.layout);
    } else {
      AppNavaigation.push(AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Image.asset(AppImages.logo)));
  }
}
