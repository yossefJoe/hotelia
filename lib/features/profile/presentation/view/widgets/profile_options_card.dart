import '../../../../../core/global_imports.dart';
import '../../../../../main.dart';
import '../../../../../providers.dart';
import 'profile_tile.dart';

class ProfileOptionsCard extends StatelessWidget {
  const ProfileOptionsCard({Key? key, required this.ref}) : super(key: key);
  final WidgetRef ref;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 100.h),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              10.vSizedBox,
              ref.read(authProvider.notifier).isUserDataLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: globalUser?.username ?? "nmnmnm",
                        style: AppsStyles.s18Bold,
                      ),
                      5.hSizedBox,
                      Icon(
                        Icons.verified,
                        color: AppColors.primary,
                        size: 20.r,
                      ),
                    ],
                  ),
              _userBio(),
              10.vSizedBox,
              ProfileTile(
                title: strings(context).edit_profile_title,
                subTitle: strings(context).edit_profile_subtitle,
                icon: Icons.person_pin_outlined,
                onTap: () {
                  AppNavaigation.push(AppRoutes.editProfile);
                },
              ),
              ProfileTile(
                title: strings(context).favourites_title,
                subTitle: strings(context).favourites_subtitle,
                icon: Icons.favorite,
                onTap: () {
                  AppNavaigation.push(AppRoutes.favourites);
                },
              ),
              ProfileTile(
                title: strings(context).language_title,
                subTitle: strings(context).language_subtitle,
                icon: FontAwesomeIcons.globe,
                onTap: () {
                  ref.read(profileNotifierProvider.notifier).toggleLocale();
                },
              ),
              ProfileTile(
                title: strings(context).theme_title,
                subTitle: strings(context).theme_subtitle,
                icon: Icons.brightness_6_outlined,
                onTap: () {
                  ref.read(profileNotifierProvider.notifier).toggleTheme();
                },
              ),

              ProfileTile(
                title: strings(context).logout_title,
                subTitle: strings(context).logout_subtitle,
                icon: Icons.logout,
                onTap: () {
                  SecureStorageService.remove("email");
                  AppNavaigation.goToLogin();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _userBio() {
    String? bio = globalUser?.bio;
    return bio == null || bio.isEmpty
        ? const SizedBox.shrink()
        : Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: AppText(
            text: globalUser?.bio ?? "nmnmnm",
            style: AppsStyles.s16Regular,
          ),
        );
  }
}
