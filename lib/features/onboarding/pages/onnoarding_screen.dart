import 'package:hotelia/core/global_imports.dart';
import '../widgets/page_view_body.dart';
import '../widgets/welcome_image.dart';

class OnnoardingScreen extends StatefulWidget {
  const OnnoardingScreen({Key? key}) : super(key: key);

  @override
  _OnnoardingScreenState createState() => _OnnoardingScreenState();
}

class _OnnoardingScreenState extends State<OnnoardingScreen> {
  PageController _pageController = PageController();

  double currentPage = 0;
  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        currentPage = _pageController.page ?? 0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(AppImages.logo, height: 80.h),
            PageViewBody(
              pageController: _pageController,
              currentPage: currentPage,
            ),

            10.verticalSpace,
            currentPage == 2
                ? Appbutton(
                  width: 300.w,
                  text:  strings(context).startyourJourney,
                  onPressed: () {
                    AppNavaigation.goToLogin();
                  },
                )
                : SizedBox.shrink(),
            Spacer(),
            WelcomeImage(),
          ],
        ),
      ),
    );
  }
}
