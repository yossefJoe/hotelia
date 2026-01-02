import 'package:hotelia/features/home/presentation/view/widgets/favourite_button.dart';

import '../../../../../core/global_imports.dart';
import '../../../../home/data/models/hotel_model.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({Key? key, required this.hotel}) : super(key: key);
  final HotelModel hotel;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            AppNavaigation.pushToPageWithParams(AppRoutes.hotelDetails, {
              "hotel": hotel,
            });
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80.w,
                height: 120.h,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: NetworkImage(hotel.image ?? ""),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              10.hSizedBox,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 150.w,
                    child: AppText(
                      text: hotel.name ?? "",
                      style: AppsStyles.s14Bold,
                    ),
                  ),
                  5.vSizedBox,

                  if (hotel.merchandisingLabels?.isNotEmpty ?? false)
                    ...hotel.merchandisingLabels!.map(
                      (label) => AppText(
                        color: AppColors.grey,
                        text: label == 'Best seller' ? "$label 🔥" : label,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        PositionedDirectional(
          end: 10,
          bottom: 10,
          child: Appbutton(
            borderRadius: 10,
            height: 30.h,
            width: 100.w,
            onPressed: () {
              AppNavaigation.pushToPageWithParams(AppRoutes.hotelBooking, {
                "hotel": hotel,
              });
            },
            color: AppColors.primary,
            text: strings(context).booknow
          ),
        ),

        Positioned(top: 5, right: 10, child: FavouriteButton(hotel)),
      ],
    );
  }
}
