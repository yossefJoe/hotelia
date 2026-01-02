import 'package:hotelia/features/auth/data/models/user_model.dart';
import 'package:hotelia/features/auth/presentation/view/widgets/pinput_widget.dart';
import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({Key? key, required this.otp, required this.user})
    : super(key: key);
  final UserModel user;
  final String otp;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  TextEditingController otpController = TextEditingController();
  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ref.listen<AsyncValue<UserModel?>>(authProvider, (_, next) { });
    final authState = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: 20.rPadding,
          child: Column(
            children: [
              AppText(
                text: strings(context).verify_email_title,
                style: AppsStyles.s18Bold,
              ),
              20.vSizedBox,
              AppText(text: strings(context).verify_email_body),
              10.vSizedBox,
              PinPutWidget(controller: otpController),
              10.vSizedBox,
              Appbutton(
                borderRadius: 10,
                isLoading: authState is AsyncLoading,
                text: strings(context).verify_email_button,
                onPressed:
                    authState is AsyncLoading
                        ? null
                        : () async {
                          if (otpController.text.length != 6) {
                            Apptoast.showError(
                              strings(context).otp_invalid_length,
                            );
                            return;
                          }

                          if (otpController.text == widget.otp) {
                            await ref
                                .read(authProvider.notifier)
                                .register(widget.user);
                          } else {
                            Apptoast.showError(strings(context).otp_invalid);
                          }
                        },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
