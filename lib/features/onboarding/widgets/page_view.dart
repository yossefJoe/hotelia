import 'package:hotelia/core/global_imports.dart';

class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({Key? key, required this.pageController})
    : super(key: key);
  final PageController pageController;
  @override
  _OnboardingPageViewState createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
 
  @override
  Widget build(BuildContext context) {
     List<Map<String, dynamic>> ads = [
    {
      "title": strings(context).onboardingtitle1,
      "description":
      strings(context).onboardingbody1
    },
    {
      "title":  strings(context).onboardingtitle2,
      "description":
           strings(context).onboardingtitle2,
    },
    {
      "title":  strings(context).onboardingtitle3,
      "description":
           strings(context).onboardingtitle3,
    },
  ];
    return PageView.builder(
      controller: widget.pageController,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText(
              text: ads[index]['title'],
              style: AppsStyles.s18Bold,
              textAlign: TextAlign.center,
            ),
            20.vSizedBox,
            AppText(
              text: ads[index]['description'],
              textAlign: TextAlign.center,
              style: AppsStyles.s14Regular,
            ),
          ],
        );
      },
    );
  }
}
