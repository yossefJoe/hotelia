import 'package:hotelia/features/profile/presentation/view/widgets/profile_options_card.dart';
import 'package:hotelia/main.dart';
import '../../../../../../core/global_imports.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: 250.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      image: DecorationImage(
                        image:
                            (globalUser?.image == null ||
                                    globalUser!.image.isEmpty)
                                ? AssetImage(AppImages.profilePic)
                                : FileImage(File(globalUser!.image)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 170.h, left: 30, right: 30),
                    child: ProfileOptionsCard(ref: ref),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
