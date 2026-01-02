import '../../../../../core/global_imports.dart';
import '../../../../../core/services/localization_service.dart';
import 'Egypt_cities.dart';
import 'category.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    Key? key,
    required this.onCategoryTap,
    required this.selectedCity,
  }) : super(key: key);
  final Function(String) onCategoryTap;
  final String selectedCity;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...egyptCities.map(
            (e) => Padding(
              padding: 10.rPadding,
              child: Category(
                onCategoryTap: onCategoryTap,
                title:
                    LocalizationService().languageCode == 'en'
                        ? e['name_en'].toString()
                        : e['name_ar'].toString(),
                isSelected: e['name_en'] == selectedCity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
