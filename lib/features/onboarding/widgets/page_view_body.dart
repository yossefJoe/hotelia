import 'package:hotelia/core/global_imports.dart';
import 'page_dots_indicator.dart';
import 'page_view.dart';

class PageViewBody extends StatelessWidget {
  const PageViewBody({
    Key? key,
    required this.pageController,
    required this.currentPage,
  }) : super(key: key);
  final PageController pageController;
  final double currentPage;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150.h,
      child: Padding(
        padding: 20.rPadding.copyWith(top: 0),
        child: Stack(
          children: [
            OnboardingPageView(pageController: pageController),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: PageDotsIndicator(
                controller: pageController,
                currentPage: currentPage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
