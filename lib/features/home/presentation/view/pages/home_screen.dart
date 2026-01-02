import 'package:hotelia/core/utils/helpers/helper_methods.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';
import '../widgets/categories_list.dart';
import '../widgets/hotel_card.dart';
import '../widgets/profile_pic.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  String? location;
  @override
  void initState() {
    initLocation();
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(homeNotifierProvider.notifier).loadMoreHotels();
    }
  }

  initLocation() async {
    final geoLocation = await HelperMethods.getCountryAndCity();
    if (geoLocation != null) {
      location = geoLocation['country']! + ", " + geoLocation['city']!;
    } else {
      location = "Cairo, Egypt";
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeNotifierProvider);
    String selectedCity = ref.read(homeNotifierProvider.notifier).choosenCity;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: 20.rPadding,
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                userLocationandPic(location ?? ""),
                10.vSizedBox,
                CategoriesList(
                  selectedCity: selectedCity,
                  onCategoryTap: (value) {
                    ref.read(homeNotifierProvider.notifier).choosenCity = value;
                    ref.read(homeNotifierProvider.notifier).refreshHotels();
                  },
                ),
                state.when(
                  loading:
                      () => Column(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: 10.rPadding,
                            child: Shimmer.fromColors(
                              baseColor: Colors.grey[300]!,
                              highlightColor: Colors.grey[100]!,
                              child: Container(
                                width: double.infinity,
                                height: 250.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  error: (e, _) => Center(child: Text(e.toString())),
                  data:
                      (hotels) => Column(
                        children: [
                          ...hotels.map(
                            (e) => Padding(
                              padding: 10.rPadding,
                              child: HotelCard(hotel: e),
                            ),
                          ),
                          if (state.isLoading) ...[
                            20.vSizedBox,
                            const Center(child: CircularProgressIndicator()),
                          ],
                        ],
                      ),
                ),
                100.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget userLocationandPic(String location) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [locationDisplay(location), const ProfilePic()],
    );
  }

  Widget locationDisplay(String location) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.location_on, color: AppColors.grey, size: 15.r),
            5.hSizedBox,
            AppText(
              text:  strings(context).location,
              style: AppsStyles.s14Regular.copyWith(color: AppColors.grey),
            ),
          ],
        ),
        5.vSizedBox,
        AppText(text: location, style: AppsStyles.s16Bold),
      ],
    );
  }
}
