import 'package:flutter/foundation.dart';
import 'package:hotelia/core/global_imports.dart';
import 'package:hotelia/features/auth/presentation/view/widgets/login_body.dart';
import '../../../../../providers.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    if (kDebugMode) {
      emailController.text = "yossefmahmod10@gmail.com";
      passController.text = "123456";
    }
    return Scaffold(
      body: Center(
        child: Padding(
          padding: 20.rPadding.copyWith(bottom: 0),
          child: SingleChildScrollView(
            child: LoginBody(
              emailController: emailController,
              passController: passController,
              formKey: _formKey,
              isLoading: authState is AsyncLoading,
              onPressed:
                  ref.read(authProvider.notifier).isLoginLoading
                      ? null
                      : () async {
                        if (_formKey.currentState!.validate()) {
                          print("Start login");
                          await ref
                              .read(authProvider.notifier)
                              .login(
                                emailController.text.trim(),
                                passController.text.trim(),
                              );
                        }
                      },
            ),
          ),
        ),
      ),
    );
  }
}
