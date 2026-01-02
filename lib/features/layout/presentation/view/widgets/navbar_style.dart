import '../../../../../core/global_imports.dart';
import 'navbar_item.dart';

class NavbarStyle extends StatelessWidget {
  final int currentIndex;
  final Function(int) onItemTap;

  const NavbarStyle({
    super.key,
    required this.currentIndex,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(50),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_items(context).length, (index) {
          final item = _items(context)[index];
          return NavbarItem(
            title: item["title"],
            icon: item["icon"],
            isSelected: currentIndex == index,
            onTap: () => onItemTap(index),
          );
        }),
      ),
    );
  }

  /// عناصر النافبار
  static List<Map<String, dynamic>> _items(BuildContext context) => [
    {"title": strings(context).home, "icon": FontAwesomeIcons.home},
    {"title": strings(context).search, "icon": FontAwesomeIcons.search},
    {"title": strings(context).profile, "icon": FontAwesomeIcons.user},
  ];
}
