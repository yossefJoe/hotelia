import 'package:pinput/pinput.dart';

import '../../../../../core/global_imports.dart';

class PinPutWidget extends StatelessWidget {
  PinPutWidget({super.key, required this.controller});
  final TextEditingController controller;
  PinTheme activeTheme = PinTheme(
    width: 56,
    height: 56,
    textStyle: TextStyle(fontSize: 20, color: AppColors.primary),
    decoration: BoxDecoration(
      color: const Color(0xffF7F7F8),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.primary),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      length: 6,
      defaultPinTheme: PinTheme(
        width: 56,
        height: 56,
        textStyle: TextStyle(fontSize: 20, color: AppColors.primary),
        decoration: BoxDecoration(
          color: const Color(0xffF7F7F8),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      submittedPinTheme: activeTheme,
      focusedPinTheme: activeTheme,
    );
  }
}
