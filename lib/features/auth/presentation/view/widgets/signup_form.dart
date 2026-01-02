import 'package:hotelia/core/global_imports.dart';

class SingUpForm extends StatelessWidget {
  const SingUpForm({Key? key, required this.formKey, required this.fullNameController, required this.emailController, required this.passwordController}) : super(key: key);
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Form(
          key: formKey,
          child: Column(
            children: [
              AppTextField(
                label:  strings(context).yourname,
                inputType: TextInputType.text,
                hint:  strings(context).enteryourname,
                validator: (value) => Validators.validateName(value),
                controller:   fullNameController,
              ),
              10.vSizedBox,
              AppTextField(
                label: strings(context).youremail,
                inputType: TextInputType.emailAddress,
                hint: strings(context).enteryouremail,
                validator: (value) => Validators.validateEmail(value),
                controller: emailController,
              ),
              10.vSizedBox,
              AppTextField(
                label: strings(context).yourpassword,
                obscureText: true,
                hint: strings(context).enteryourpassword,
                validator: (value) => Validators.validatePassword(value),
                controller: passwordController,
              ),
            ],
          ),
        );
      },
    );
  }
}
