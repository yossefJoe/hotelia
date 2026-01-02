import 'package:hotelia/features/home/presentation/view/widgets/Egypt_cities.dart';
import 'package:hotelia/features/search/presentation/view/widgets/search_item.dart';
import 'package:hotelia/providers.dart';

import '../../../../../core/global_imports.dart';
import '../../../../home/data/models/hotel_model.dart';
import '../../../../home/presentation/view/widgets/categories_list.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  TextEditingController hotelSearchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // إضافة listener للـ search
    hotelSearchController.addListener(_onSearchChanged);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      // تأكد إن مفيش search query عشان الـ pagination يشتغل
      if (searchQuery.isEmpty) {
        ref.read(homeNotifierProvider.notifier).loadMoreHotels();
      }
    }
  }

  void _onSearchChanged() {
    setState(() {
      searchQuery = hotelSearchController.text.trim();
    });
  }

  @override
  void dispose() {
    hotelSearchController.removeListener(_onSearchChanged);
    hotelSearchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // دالة للـ filtering
  List<HotelModel> _filterHotels(List<HotelModel> hotels) {
    if (searchQuery.isEmpty) {
      return hotels;
    }
    return hotels.where((hotel) {
      return hotel.name?.toLowerCase().contains(searchQuery.toLowerCase()) ??
          false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeNotifierProvider);
    String selectedCity = ref.read(homeNotifierProvider.notifier).choosenCity;

    return Scaffold(
      body: SafeArea(
        child: Column(
          // غيرنا من SingleChildScrollView لـ Column
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  height: 200.h,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImages.hotelPhoto),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Container(
                    color: AppColors.secondary.withOpacity(0.7),
                    padding: 20.rPadding,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          text: "Choose Your Favourite",
                          style: AppsStyles.s24Bold.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                        5.vSizedBox,
                        AppText(
                          text: "Find your favourite hotel",
                          style: AppsStyles.s16Regular.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 175.h,
                  left: 30,
                  right: 30,
                  child: AppTextField(
                    borderRadius: 30,
                    needBorder: false,
                    suffix: Icon(
                      Icons.search,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                    hint: "Search for hotels....",
                    controller: hotelSearchController,
                  ),
                ),
              ],
            ),
            10.vSizedBox,
            Expanded(
              // عشان الـ ListView ياخد المساحة المتبقية
              child: searchBody(state, selectedCity),
            ),
          ],
        ),
      ),
    );
  }

  Widget searchBody(AsyncValue<List<HotelModel>> state, String selectedCity) {
    return state.when(
      loading: () => Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(e.toString())),
      data: (hotels) {
        final filteredHotels = _filterHotels(hotels);

        return Column(
          children: [
            Padding(
              padding: 20.rPadding.copyWith(bottom: 0),
              child: CategoriesList(
                selectedCity: selectedCity,
                onCategoryTap: (value) {
                  ref.read(homeNotifierProvider.notifier).choosenCity = value;
                  ref.read(homeNotifierProvider.notifier).refreshHotels();
                },
              ),
            ),
            Expanded(
              child:
                  filteredHotels.isNotEmpty
                      ? ListView.separated(
                        controller: _scrollController, // مهم جداً!
                        padding: 20.rPadding,
                        itemBuilder: (context, index) {
                          // عرض loading indicator في آخر item
                          if (index == filteredHotels.length &&
                              searchQuery.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return Padding(
                            padding: 10.rPadding,
                            child: SearchItem(hotel: filteredHotels[index]),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return filteredHotels.length - 1 == index
                              ? const SizedBox.shrink()
                              : Divider(
                                height: 2,
                                thickness: 2,
                                indent: 10,
                                endIndent: 10,
                              );
                        },
                        itemCount: filteredHotels.length,
                      )
                      : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: AppColors.grey,
                            ),
                            16.vSizedBox,
                            Text(
                              searchQuery.isEmpty
                                  ?  strings(context).nohotels
                                  :  strings(context).noResults.replaceAll("\$searchQuery", searchQuery),
                              style: AppsStyles.s16Bold.copyWith(
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
            ),
          ],
        );
      },
    );
  }
}
