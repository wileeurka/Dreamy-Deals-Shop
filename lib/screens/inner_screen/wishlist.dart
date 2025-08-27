import 'package:dreamy_deals/providers/cart_provider.dart';
import 'package:dreamy_deals/providers/wishlist_provider.dart';
import 'package:dreamy_deals/root_screen.dart';
import 'package:dreamy_deals/services/assets_manager.dart';
import 'package:dreamy_deals/services/my_app_functions.dart';
import 'package:dreamy_deals/widgets/empty_bag.dart';
import 'package:dreamy_deals/widgets/titile_text.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/products/product_widget.dart';

class WishlistScreen extends StatelessWidget {
  static const routName = "/WishlistScreen";
  const WishlistScreen({super.key});
  final bool isEmpty = true;

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    return wishlistProvider.getWishlists.isEmpty
        ? Scaffold(
            body: EmptyBagWidget(
              imagePath: AssetsManager.bagWish,
              title: "Nothing in ur wishlist yet",
              subtitle:
                  "Looks like your cart is empty, add something and make me happy",
              buttonText: "Shop now",
              function: () async {
                Navigator.of(context).pushNamed(RootScreen.routeName);
              },
            ),
          )
        : Scaffold(
            appBar: AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(AssetsManager.shoppingCart),
              ),
              title: TitleTextWidget(
                  label: "Wishlist (${wishlistProvider.getWishlists.length})"),
              actions: [
                IconButton(
                  onPressed: () {
                    MyAppFunctions.showErrorOrWarningDialog(
                      isError: false,
                      context: context,
                      subtitle: "Clear wishlist?",
                      fct: () {
                        wishlistProvider.clearWishlistFromFirebase().then((_) {
                          wishlistProvider.clearLocalWishlist();
                        });
                      },
                    );
                  },
                  icon: const Icon(
                    Icons.delete_forever_rounded,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            body: DynamicHeightGridView(
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              builder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ProductWidget(
                    productId: wishlistProvider.getWishlists.values
                        .toList()[index]
                        .productId,
                  ),
                );
              },
              itemCount: wishlistProvider.getWishlists.length,
              crossAxisCount: 2,
            ),
          );
  }
}
