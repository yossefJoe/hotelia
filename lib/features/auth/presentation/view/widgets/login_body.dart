import '../../../../../core/global_imports.dart';
import '../../../../../core/services/google_sign_in_service.dart';
import '../../../../../providers.dart';
import 'different_auth.dart';
import 'login_form.dart';

class LoginBody extends ConsumerWidget {
  const LoginBody({
    Key? key,

    required this.formKey,
    required this.emailController,
    required this.passController,
    required this.onPressed,
    required this.isLoading,
  }) : super(key: key);
  final TextEditingController emailController;
  final TextEditingController passController;
  final GlobalKey<FormState> formKey;
  final void Function()? onPressed;
  final bool isLoading;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(AppImages.logo, height: 80.h),
        AppText(text: strings(context).welcomeback, style: AppsStyles.s18Bold),
        AppText(
          text: strings(context).loginwlecomemessage,
          style: AppsStyles.s14Regular,
        ),
        20.vSizedBox,
        LoginForm(
          emailController: emailController,
          passController: passController,
          formKey: formKey,
        ),
        // Align(
        //   alignment: Alignment.bottomRight,
        //   child: AppTextButton(
        //     text: strings(context).forgotPassword,
        //     color: AppColors.primary,
        //     onPressed: () {},
        //     isUnderlined: true,
        //   ),
        // ),
        10.vSizedBox,
        Appbutton(
          borderRadius: 10,

          isLoading: isLoading,
          text: strings(context).login,
          onPressed: onPressed,
        ),
        10.vSizedBox,
        DifferentAuth(
          title: strings(context).noAccount,
          buttonTitle: strings(context).signUp,
          routeName: AppRoutes.register,
        ),
        Appbutton(
          borderRadius: 10,
          needBorder: true,
          child: socialSignInBody(
            FontAwesomeIcons.google,
            strings(context).signupwithgooogle,
          ),
          color: AppColors.white,
          borderColor: AppColors.black,
          onPressed:
              ref.read(authProvider.notifier).isGoogleLoading
                  ? null
                  : () async {
                    await ref.read(authProvider.notifier).loginWithGoogle();
                  },
        ),
        20.vSizedBox,
        // Appbutton(
        //   borderRadius: 10,
        //   needBorder: true,
        //   child: socialSignInBody(
        //     FontAwesomeIcons.facebook,
        //     "Login with Facebook",
        //   ),
        //   color: AppColors.white,
        //   borderColor: AppColors.black,
        //   onPressed: () {
        //     GoogleAuthService.instance.signIn();
        //   },
        // ),
      ],
    );
  }

  Widget socialSignInBody(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: AppColors.black),
        10.hSizedBox,
        AppText(text: text, style: AppsStyles.s12Bold),
      ],
    );
  }
}
