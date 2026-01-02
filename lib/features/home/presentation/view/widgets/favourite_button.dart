import 'package:hotelia/features/home/data/models/hotel_model.dart';

import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';

class FavouriteButton extends ConsumerWidget {
  const FavouriteButton(this.hotel, {super.key});
  final HotelModel hotel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileNotifierProvider);
    final notifier = ref.read(profileNotifierProvider.notifier);

    final isFavourite = profile.favourites.any((h) => h.key == hotel.key);

    return GestureDetector(
      onTap: () async {
        await notifier.toggleFavourite(hotel);
      },
      child: Container(
        padding: 8.rPadding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Theme.of(context).colorScheme.onPrimary,
        ),
        child: Icon(
          isFavourite ? Icons.favorite : Icons.favorite_border,
          color: AppColors.accentRed,
          size: 20.r,
        ),
      ),
    );
  }
}
