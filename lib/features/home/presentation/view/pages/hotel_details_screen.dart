import 'package:hotelia/core/utils/url_launcher_utils.dart';
import 'package:hotelia/features/home/presentation/view/widgets/Egypt_cities.dart';
import 'package:hotelia/features/home/presentation/view/widgets/favourite_button.dart';

import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';
import '../../../data/models/hotel_model.dart';
import '../widgets/rating_bar.dart';

class HotelDetailsScreen extends ConsumerWidget {
  const HotelDetailsScreen({super.key, required this.hotel});
  final HotelModel hotel;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String selectedCity = ref.read(homeNotifierProvider.notifier).choosenCity;
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        color: Theme.of(context).colorScheme.onPrimary,
        height: 80.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            price(context),
            Appbutton(
              borderRadius: 10,
              height: 40.h,
              width: 120.w,
              onPressed: () {
                AppNavaigation.pushToPageWithParams(AppRoutes.hotelBooking, {
                  "hotel": hotel,
                });
              },
              color: AppColors.primary,
              text: strings(context).booknow,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SingleChildScrollView(
                child: Stack(
                  children: [
                    hotelPhoto(context, hotel),
                    Padding(
                      padding: EdgeInsets.only(top: 220.h),
                      child: detailsCard(hotel, selectedCity, context),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailsCard(
    HotelModel hotel,
    String selectedCity,
    BuildContext context,
  ) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ratingBar(hotel.reviewSummary ?? ReviewSummary()),
              10.vSizedBox,
              AppText(text: hotel.name ?? "", style: AppsStyles.s20Bold),

              5.vSizedBox,
              Divider(color: AppColors().greyLight),

              AppText(
                maxLines: 20,
                text: strings(context).aboutcity,
                style: AppsStyles.s16Bold,
              ),
              5.vSizedBox,
              AppText(
                maxLines: 20,
                text:
                    "${egyptCities.firstWhere((element) => element['name_en'] == selectedCity)['desc_en']}",
                style: AppsStyles.s16Regular.copyWith(color: AppColors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget ratingBar(ReviewSummary reviewSummary) {
    return Row(
      children: [
        HotelRatingBar(rating: 4.5),
        5.hSizedBox,
        AppText(
          text: "${reviewSummary.rating}/5",
          style: AppsStyles.s14Bold.copyWith(color: AppColors.grey),
        ),
        Spacer(),
        IconButton(
          onPressed: () {
            UrlLauncherUtils.openMapLocation(
              hotel.geo?.latitude ?? 0,
              hotel.geo?.longitude ?? 0,
            );
          },
          icon: Icon(Icons.location_on, color: AppColors.primary, size: 30.r),
        ),
      ],
    );
  }

  Widget price(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          text: strings(context).placeprice,
          style: AppsStyles.s14Bold.copyWith(color: AppColors.grey),
        ),
        5.vSizedBox,
        AppText(
          text:
              '\$${hotel.priceRanges?.minimum ?? ""}-\$${hotel.priceRanges?.maximum ?? ""} /day',
          style: AppsStyles.s18Bold,
        ),
      ],
    );
  }

  Widget hotelPhoto(BuildContext context, HotelModel hotel) {
    return Container(
      width: double.infinity,
      height: 250.h,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(hotel.image ?? ""),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: 30.rPadding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [backButton(context), FavouriteButton(hotel)],
        ),
      ),
    );
  }

  Widget backButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavaigation.pop();
      },
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.onPrimary,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.arrow_back, size: 24.r),
      ),
    );
  }
}
