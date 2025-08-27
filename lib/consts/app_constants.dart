import 'package:dreamy_deals/models/categories_model.dart';
import 'package:dreamy_deals/services/assets_manager.dart';

class AppConstants {
  static const String imageUrl =
      'https://img01.ztat.net/article/spp-media-p1/f77d5e730f40484e8a9db9d49ae73447/cc1f9f2c3c1643c68b2eb61a01f74d0d.jpg?imwidth=1800&filter=packshot';
  static List<String> bannersImages = [
    AssetsManager.banner1,
    AssetsManager.banner2
  ];
  static List<CategoriesModel> CategoriesList = [
    CategoriesModel(
      id: "Phones",
      image: AssetsManager.mobiles,
      name: "Phones",
    ),
    CategoriesModel(
      id: "Laptops",
      image: AssetsManager.pc,
      name: "Laptops",
    ),
    CategoriesModel(
      id: "Electronics",
      image: AssetsManager.electronics,
      name: "Electronics",
    ),
    CategoriesModel(
      id: "Watches",
      image: AssetsManager.watch,
      name: "Watches",
    ),
    CategoriesModel(
      id: "Clothes",
      image: AssetsManager.fashion,
      name: "Clothes",
    ),
    CategoriesModel(
      id: "Shoes",
      image: AssetsManager.shoes,
      name: "Shoes",
    ),
    CategoriesModel(
      id: "Books",
      image: AssetsManager.book,
      name: "Books",
    ),
    CategoriesModel(
      id: "Cosmetics",
      image: AssetsManager.cosmetics,
      name: "Cosmetics",
    ),
  ];

  static var latestProducts;
}
