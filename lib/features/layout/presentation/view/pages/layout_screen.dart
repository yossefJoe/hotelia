import 'package:hotelia/features/home/presentation/view/pages/home_screen.dart';
import 'package:hotelia/features/profile/presentation/view/pages/profile_screen.dart';
import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';
import '../../../../search/presentation/view/pages/search_screen.dart';
import '../widgets/navbar_style.dart';

class LayoutScreen extends ConsumerStatefulWidget {
  const LayoutScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends ConsumerState<LayoutScreen> {
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);

  final List<Widget> _pages = [HomeScreen(), SearchScreen(), ProfileScreen()];

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  Future<void> getUserData() async {
    await ref.read(authProvider.notifier).getUserData();
  }

  @override
  void dispose() {
    currentIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // الصفحات
          ValueListenableBuilder<int>(
            valueListenable: currentIndex,
            builder: (context, index, _) {
              return _pages[index];
            },
          ),

          // Navbar floating
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ValueListenableBuilder<int>(
              valueListenable: currentIndex,
              builder: (context, index, _) {
                return NavbarStyle(
                  currentIndex: index,
                  onItemTap: (i) {
                    currentIndex.value = i;
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
