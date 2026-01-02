import 'package:flutter/foundation.dart';
import 'package:hotelia/core/global_imports.dart';
import 'package:hotelia/core/services/otp_service.dart';
import '../../../../../providers.dart';
import '../../../data/models/user_model.dart';
import '../widgets/signup_body.dart';

class SingUpScreen extends StatefulWidget {
  const SingUpScreen({Key? key}) : super(key: key);

  @override
  _SingUpScreenState createState() => _SingUpScreenState();
}

class _SingUpScreenState extends State<SingUpScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: 20.rPadding,
          child: Stack(
            children: [
              SingleChildScrollView(
                child: SignupBody(
                  fullNameController: fullNameController,
                  emailController: emailController,
                  passwordController: passwordController,
                  formKey: _formKey,
                  isLoading: _isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _isLoading = true;
                      OtpService.sendEmail(
                        UserModel(
                          password: passwordController.text.trim(),
                          email: emailController.text.trim(),
                          username: fullNameController.text.trim(),
                          image: "",
                        ),
                      );
                    }
                  },
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: AppText(
                  text:
                      strings(context).byclicking,
                  style: AppsStyles.s12Regular,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
