 import 'package:hotelia/core/global_imports.dart';

class DifferentAuth extends StatelessWidget {
  const DifferentAuth({Key? key, required this.title, required this.routeName, required this.buttonTitle})
    : super(key: key);
  final String title;
  final String buttonTitle;
  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title),
        AppTextButton(text: buttonTitle, color: AppColors.primary, onPressed: () {
          AppNavaigation.goToPage(routeName,);
        }),
      ],
    );
  }
}
