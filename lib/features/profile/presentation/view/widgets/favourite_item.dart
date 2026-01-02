import 'package:hotelia/features/home/data/models/hotel_model.dart';
import 'package:hotelia/features/home/presentation/view/widgets/favourite_button.dart';
import '../../../../../core/global_imports.dart';

class FavouriteItem extends StatelessWidget {
  const FavouriteItem({Key? key, required this.hotel}) : super(key: key);
  final HotelModel hotel;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    hotel.image!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(top: 10, right: 10, child: FavouriteButton(hotel)),
              ],
            ),
            10.vSizedBox,
            // اسم الفندق
            AppText(
              text: hotel.name ?? "",
              style: AppsStyles.s16Bold,
              overflow: TextOverflow.ellipsis,
            ),
            10.vSizedBox,
            // زر التفاصيل
            SizedBox(
              width: double.infinity,
              child: Appbutton(
                borderRadius: 8,
                height: 45,
                onPressed: () {
                  AppNavaigation.pushToPageWithParams(AppRoutes.hotelDetails, {
                    "hotel": hotel,
                  });
                },
                text: strings(context).showdetails
              ),
            ),
          ],
        ),
      ),
    );
  }
}
