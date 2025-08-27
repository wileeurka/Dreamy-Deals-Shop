import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductsProvider with ChangeNotifier {
  List<ProductModel> products = [];

  List<ProductModel> get getProducts => products;

  final productDb = FirebaseFirestore.instance.collection("products");

  Future<void> fetchProducts() async {
    try {
      final productSnapshot =
          await productDb.orderBy('createdAt', descending: false).get();
      products = productSnapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList();
      notifyListeners();
    } catch (e) {
      print("Error fetching products: $e");
      rethrow;
    }
  }

  Stream<List<ProductModel>> fetchProductsStream() {
    return productDb.orderBy('createdAt', descending: false).snapshots().map(
      (snapshot) {
        products = snapshot.docs
            .map((doc) => ProductModel.fromFirestore(doc))
            .toList();
        notifyListeners();
        return products;
      },
    );
  }

  ProductModel? findByProdId(String productId) {
    try {
      return products.firstWhere((p) => p.productId == productId);
    } catch (e) {
      return null;
    }
  }

  List<ProductModel> findByCategory({required String categoryName}) {
    return products
        .where((p) =>
            p.productCategory.trim().toLowerCase() ==
            categoryName.trim().toLowerCase())
        .toList();
  }

  List<ProductModel> searchQuery(
      {required String searchText,
      required List<ProductModel> passedList}) {
    return passedList
        .where((p) =>
            p.productTitle.toLowerCase().contains(searchText.toLowerCase()))
        .toList();
  }
}

 