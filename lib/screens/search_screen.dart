import 'package:dreamy_deals/models/product_model.dart';
import 'package:dreamy_deals/providers/products_provider.dart';
import 'package:dreamy_deals/widgets/products/product_widget.dart';
import 'package:dreamy_deals/widgets/titile_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';

class SearchScreen extends StatefulWidget {
  static const routeName = '/SearchScreen';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchTextController;

  @override
  void initState() {
    searchTextController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchTextController.dispose();
    super.dispose();
  }

  List<ProductModel> productListSearch = [];

  @override
  Widget build(BuildContext context) {
    final productsProvider =
        Provider.of<ProductsProvider>(context, listen: false);
    String? passedCategory =
        ModalRoute.of(context)!.settings.arguments as String?;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: TitleTextWidget(label: passedCategory ?? "Search products"),
        ),
        body: StreamBuilder<List<ProductModel>>(
          stream: productsProvider.fetchProductsStream(),
          builder: (context, snapshot) {
            if (!snapshot.hasData)
              return const Center(child: CircularProgressIndicator());
            if (snapshot.data!.isEmpty)
              return const Center(child: Text("No products added"));

            List<ProductModel> productList = passedCategory == null
                ? snapshot.data!
                : snapshot.data!
                    .where((p) =>
                        p.productCategory.toLowerCase() ==
                        passedCategory.toLowerCase())
                    .toList();

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: searchTextController,
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          searchTextController.clear();
                          setState(() => productListSearch.clear());
                        },
                        child: const Icon(Icons.clear, color: Colors.red),
                      ),
                    ),
                    onSubmitted: (value) {
                      setState(() {
                        productListSearch = productsProvider.searchQuery(
                            searchText: searchTextController.text,
                            passedList: productList);
                      });
                    },
                  ),
                ),
                if (searchTextController.text.isNotEmpty &&
                    productListSearch.isEmpty)
                  const Center(child: Text("No products found")),
                Expanded(
                  child: DynamicHeightGridView(
                    itemCount: searchTextController.text.isNotEmpty
                        ? productListSearch.length
                        : productList.length,
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    builder: (context, index) {
                      final product = searchTextController.text.isNotEmpty
                          ? productListSearch[index]
                          : productList[index];
                      return ProductWidget(productId: product.productId);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
