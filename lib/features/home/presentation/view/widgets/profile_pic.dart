import 'package:hotelia/core/global_imports.dart';

class ProfilePic extends StatelessWidget {
  const ProfilePic({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50.r,
      height: 50.r,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.black),
        shape: BoxShape.circle,
        image: DecorationImage(
          image: AssetImage(AppImages.profilePic),
          fit: BoxFit.fill,
        ),
      ),
    );
  }
}
