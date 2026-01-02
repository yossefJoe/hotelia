import 'package:dots_indicator/dots_indicator.dart';
 import 'package:hotelia/core/global_imports.dart';

class PageDotsIndicator extends StatelessWidget {
  const PageDotsIndicator({
    Key? key,
    required this.controller,
    required this.currentPage,
  }) : super(key: key);
  final PageController controller;
  final double currentPage;

  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      decorator: DotsDecorator(
        color: AppColors.primary.withOpacity(0.5),
        activeColor: AppColors.primary,
        size: const Size(10.0, 10.0),
        activeSize: const Size(12.0, 12.0),
      ),
      dotsCount: 3,
      position: currentPage,
    );
  }
}
