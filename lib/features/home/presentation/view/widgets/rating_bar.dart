import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../../../../../core/global_imports.dart';

class HotelRatingBar extends StatelessWidget {
  const HotelRatingBar({Key? key, required this.rating}) : super(key: key);
  final double rating;
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RatingBar.builder(
        unratedColor: AppColors.borderGrey,
        initialRating: rating,
        minRating: 1,
        direction: Axis.horizontal,
        allowHalfRating: true,
        itemCount: 5,
        itemSize: 20.r,
        itemPadding: const EdgeInsets.symmetric(horizontal: 2),
        itemBuilder:
            (context, _) => const Icon(Icons.star, color: AppColors.primary),
        onRatingUpdate: (rating) {
          print(rating);
        },
      ),
    );
  }
}
