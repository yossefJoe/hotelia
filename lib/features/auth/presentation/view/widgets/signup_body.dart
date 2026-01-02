import '../../../../../core/global_imports.dart';
import 'different_auth.dart';
import 'signup_form.dart';

class SignupBody extends StatelessWidget {
  const SignupBody({Key? key, required this.emailController, required this.passwordController, required this.formKey, this.onPressed, required this.isLoading, required this.fullNameController}) : super(key: key);
  final TextEditingController emailController;
  final TextEditingController passwordController;
    final TextEditingController fullNameController;
  final GlobalKey<FormState> formKey;
  final void Function()? onPressed;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(AppImages.logo, height: 80.h),
        AppText(text: strings(context).joinnow, style: AppsStyles.s18Bold),
        AppText(
          text: strings(context).signupwelcomebody,
          style: AppsStyles.s14Regular,
        ),
        20.vSizedBox,
        SingUpForm(
          fullNameController: fullNameController,
          emailController: emailController,
          passwordController: passwordController,
          formKey: formKey,
        ),
        20.vSizedBox,
        Appbutton(
          borderRadius: 10,
          isLoading: isLoading,
          text:  strings(context).signUp,
          onPressed:  onPressed,
             
        ),
        10.vSizedBox,
        DifferentAuth(
          title: strings(context).alreadyHaveAccount,
          buttonTitle: strings(context).login,
          routeName: AppRoutes.login,
        ),
      ],
    );
  }
}
