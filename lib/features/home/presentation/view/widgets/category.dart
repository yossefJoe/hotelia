import 'package:hotelia/core/global_imports.dart';
import 'package:hotelia/features/home/presentation/view/widgets/Egypt_cities.dart';
import '../../../../../core/services/localization_service.dart';

class Category extends StatelessWidget {
  const Category({
    Key? key,
    required this.onCategoryTap,
    required this.title,
    required this.isSelected,
  }) : super(key: key);
  final Function(String) onCategoryTap;
  final String title;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onCategoryTap(getTitle()!), // <--- هنا التعديل

      child: Container(
        padding: 8.rPadding,
        decoration: BoxDecoration(
          border: !isSelected ? Border.all(color: AppColors.grey) : null,
          borderRadius: BorderRadius.circular(20),
          color:
              isSelected
                  ? AppColors.secondary
                  : Theme.of(context).colorScheme.surface,
        ),
        child: Center(
          child: Text(
            title,
            style: AppsStyles.s12Bold.copyWith(
              color: isSelected ? AppColors.white : AppColors.grey,
            ),
          ),
        ),
      ),
    );
  }

  String? getTitle() {
    return LocalizationService().languageCode == 'en'
        ? egyptCities.firstWhere(
          (element) => element['name_en'] == title,
        )['name_en']
        : egyptCities.firstWhere(
          (element) => element['name_ar'] == title,
        )['name_en'];
  }
}
