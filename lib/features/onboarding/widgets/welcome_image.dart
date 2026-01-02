import 'package:hotelia/core/global_imports.dart';


class WelcomeImage extends StatelessWidget {
  const WelcomeImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 150.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
            color: AppColors.primary,
          ),
        ),
        Positioned(bottom: -20, right: 0, left: 0, child: imagePart()),
      ],
    );
  }
  Widget imagePart() {
    return Container(
      height: 500.h,
      width: 500.w,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImages.splash),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
