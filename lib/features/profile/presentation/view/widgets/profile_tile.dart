import 'package:hotelia/core/widgets/custom_listtile.dart';

import '../../../../../core/global_imports.dart';

class ProfileTile extends StatelessWidget {
  const ProfileTile({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.icon,
    required this.onTap,
  }) : super(key: key);
  final String title;
  final String subTitle;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return CustomListTile(
      title: AppText(text: title, style: AppsStyles.s16Bold),
      subtitle: AppText(
        text: subTitle,
        style: AppsStyles.s14Regular.copyWith(color: AppColors.grey),
      ),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: EdgeInsets.all(10),
          color: AppColors.primary,
          child: Icon(icon, color: AppColors.white, size: 20.r),
        ),
      ),
      onTap: onTap,
      trailing: Icon(Icons.arrow_right, size: 25.r),
    );
  }
}
