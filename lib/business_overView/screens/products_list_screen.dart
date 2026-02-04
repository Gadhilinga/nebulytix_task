import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/business_overView/controller/products_controller.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListScreen extends StatefulWidget {
  ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductsController controller = Get.put(ProductsController());

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.appBg,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A8F4D),
          centerTitle: true,
          title: const Text(
            "Product",
            style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              size: 18,
              color: Colors.white,
            ),
            onPressed: () => Get.back(),
          ),
        ),

        floatingActionButton: SizedBox(
          width: 72,
          height: 72,
          child: FloatingActionButton(
            backgroundColor: AppColors.floatingColor,
            onPressed: () {},
            shape: const CircleBorder(),

            child: SvgCommonWidget(
              asset: AppImages.floatingIcon,
              width: 24,
              height: 24,
              color: Colors.black,
            ),
          ),
        ),

        body: Column(
          children: [
            const SizedBox(height: 12),

            // SEARCH + ADD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: controller.onSearch,
                      decoration: InputDecoration(
                        hintText: "Search Id",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: const Icon(Icons.mic),
                        filled: true,
                        fillColor: AppColors.lightBlue,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color.fromARGB(255, 191, 191, 191),
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Text('Add'),
                        SizedBox(width: 6),
                        SvgCommonWidget(height: 20, asset: AppImages.addIcon),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Expanded(child: Text("Product")),
                  Text("Price"),
                  SizedBox(width: 30),
                  Text("Stock"),
                  SizedBox(width: 20),
                  Text("More"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // PRODUCT LIST
            Expanded(
              child: Obx(
                () => ListView.separated(
                  separatorBuilder: (context, index) => Divider(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final item = controller.filteredProducts[index];
                    return _productTile(item);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productTile(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
        Image.network(
          height: 90,
          'https://images.stockcake.com/public/e/1/f/e1f26bd7-b99b-40aa-a70b-391071b294ec_large/fresh-milk-outside-stockcake.jpg'),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  item["desc"],
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Text("₹ ${item["price"]}"),
          const SizedBox(width: 20),
          Text(item["stock"], style: const TextStyle(color: Colors.green)),
          const SizedBox(width: 16),
          const Icon(Icons.more_vert),
        ],
      ),
    );
  }
}
