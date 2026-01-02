import 'package:hotelia/core/widgets/custom_appBar.dart';
import 'package:hotelia/features/profile/presentation/view/widgets/favourite_item.dart';

import '../../../../../core/global_imports.dart';
import '../../../../../providers.dart';
import '../../../../home/presentation/view/widgets/hotel_card.dart';

class FavouritesPage extends ConsumerWidget {
  const FavouritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // استخدم watch عشان يتحدث تلقائيًا عند أي تغيير
    final profileState = ref.watch(profileNotifierProvider);
    final favourites = profileState.favourites;

    return Scaffold(
      appBar: CustomAppBar(title: strings(context).favourites),
      body: SafeArea(
        child:
            favourites.isEmpty
                ? Center(child: Text(strings(context).noFavourites))
                : GridView.builder(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final hotel = favourites[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.r),
                      child: FavouriteItem(hotel: hotel),
                    );
                  },
                  itemCount: favourites.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisExtent: 320.h,
                    crossAxisCount: 2,
                    mainAxisSpacing: 5,
                    crossAxisSpacing: 5,
                  ),
                ),
      ),
    );
  }
}
