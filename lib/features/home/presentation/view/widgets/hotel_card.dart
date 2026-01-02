import 'package:hotelia/features/home/data/models/hotel_model.dart';

import '../../../../../core/global_imports.dart';
import 'favourite_button.dart';

class HotelCard extends StatelessWidget {
  const HotelCard({Key? key, required this.hotel}) : super(key: key);
  final HotelModel hotel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        AppNavaigation.pushToPageWithParams(AppRoutes.hotelDetails, {
          "hotel": hotel,
        });
      },
      child: Container(
        padding: 10.rPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: 10.rPadding,
              width: double.infinity,
              height: 200.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: NetworkImage(hotel.image ?? ""),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: FavouriteButton(
                      hotel
                    ),
                  ),
                  Spacer(),
                  rating(hotel.reviewSummary ?? ReviewSummary()),
                ],
              ),
            ),

            10.vSizedBox,
            AppText(text: hotel.name ?? "", style: AppsStyles.s16Bold),
            5.vSizedBox,
            AppText(
              text:
                  hotel.priceRanges == null
                      ? strings(context).pricesnotavailable
                      : showPrices(),
              style: AppsStyles.s14Bold,
            ),
          ],
        ),
      ),
    );
  }

  Widget rating(ReviewSummary ratingData) {
    return Row(
      children: [
        Icon(Icons.star, color: AppColors.primary, size: 20.r),
        5.hSizedBox,
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "${ratingData.rating ?? 0}",
                style: AppsStyles.s14Bold.copyWith(color: AppColors.primary),
              ),

              TextSpan(
                text: " (${ratingData.count ?? 0})",
                style: AppsStyles.s14Bold.copyWith(
                  color: AppColors().greyLight,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String showPrices() {
    return "Starts from    ${hotel.priceRanges?.minimum ?? ""}\$-${hotel.priceRanges?.maximum ?? ""}\$";
  }
}
