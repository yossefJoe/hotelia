import 'dart:io';

import 'package:flutter_riverpod/legacy.dart';
import 'package:hotelia/core/utils/helpers/helper_methods.dart';
import 'package:hotelia/core/widgets/custom_appBar.dart';
import 'package:hotelia/core/widgets/custom_drop_down.dart';
import 'package:hotelia/features/profile/presentation/view/widgets/edit_image.dart';

import '../../../../../core/global_imports.dart';
import '../../../../../main.dart';
import '../../../../../providers.dart';
import '../../../../auth/data/models/user_model.dart';
import '../widgets/image_bottom_sheet.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();
  late String gender;
  final pickedImageProvider = StateProvider<File?>((ref) => null);
  @override
  void initState() {
    nameController.text = globalUser?.username ?? "";
    bioController.text = globalUser?.bio ?? "";
    birthdayController.text = globalUser?.birthday ?? "";
    gender = globalUser?.gender ?? "Male";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(profileNotifierProvider.notifier);
    final pickedImage = ref.watch(pickedImageProvider);

    return Scaffold(
      appBar: CustomAppBar(title: strings(context).edit_profile_title),
      body: SafeArea(
        child: Padding(
          padding: 20.rPadding,
          child: SingleChildScrollView(
            child: Column(
              children: [
                EditImage(
                  pickedImage: pickedImage,
                  onTap: () async {
                    final image = await showImageSourceSheet(context);
                    if (image != null) {
                      ref.read(pickedImageProvider.notifier).state = image;
                    }
                  },
                ),
                20.vSizedBox,
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      AppTextField(
                        label: strings(context).yourname,
                        inputType: TextInputType.emailAddress,
                        hint: strings(context).enteryourname,
                        validator: (value) => Validators.validateName(value),
                        controller: nameController,
                      ),
                      10.vSizedBox,
                      AppTextField(
                        label: strings(context).your_bio_label,
                        inputType: TextInputType.multiline,
                        hint: strings(context).your_bio_hint,
                        controller: bioController,
                      ),

                      10.vSizedBox,
                      AppTextField(
                        label: strings(context).your_birthday_label,
                        readOnly: true,
                        hint: strings(context).your_birthday_hint,
                        controller: birthdayController,
                        suffix: IconButton(
                          onPressed: () async {
                            final selectedDate = await HelperMethods.selectDate(
                              context,
                              birthdayController.text,
                            );

                            if (selectedDate != null) {
                              setState(() {
                                birthdayController.text = selectedDate;
                              });
                            }

                            print(birthdayController.text); // دلوقتي هيتحدث صح
                          },

                          icon: Icon(Icons.calendar_today),
                        ),
                      ),
                      10.vSizedBox,
                      CustomSmallDropdown(
                        items: [
                          {
                            'value': 'Male',
                            'title': strings(context).gender_male,
                          },
                          {
                            'value': 'Female',
                            'title': strings(context).gender_female,
                          },
                        ],
                        value: gender,
                        onChanged: (value) {
                          setState(() {
                            gender = value!;
                          });
                        },
                      ),
                      30.vSizedBox,
                      Appbutton(
                        isLoading:
                            ref
                                .watch(profileNotifierProvider)
                                .isUpdatingProfile,
                        text: strings(context).save,
                        onPressed:
                            ref.watch(profileNotifierProvider).isUpdatingProfile
                                ? null
                                : () {
                                  final user = UserModel(
                                    id: globalUser?.id,
                                    email: globalUser!.email,
                                    password: globalUser!.password,
                                    username: globalUser!.username,
                                    image:
                                        pickedImage?.path ??
                                        (globalUser?.image ?? ""),
                                    bio: bioController.text,
                                    birthday: birthdayController.text,
                                    gender: gender,
                                  );
                                  if (formKey.currentState!.validate()) {
                                    notifier.updateProfile(user);
                                  }
                                },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
