
 import 'package:hotelia/core/global_imports.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({Key? key, required this.formKey, required this.emailController, required this.passController}) : super(key: key);
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passController;

  @override
  Widget build(BuildContext context) {
    return Form(
          key: formKey,
          child: Column(
            children: [
              AppTextField(
                label: strings(context).youremail,
                inputType: TextInputType.emailAddress,
                hint: strings(context).enteryouremail,
                validator: (value) => Validators.validateEmail(value),
                controller: emailController,
              ),
              10.vSizedBox,
              AppTextField(
                label:  strings(context).yourpassword,
                obscureText: true,
                hint:  strings(context).enteryourpassword,
                validator: (value) => Validators.validatePassword(value),
                controller: passController,
              ),
            ],
          ),
        );
  }
}
