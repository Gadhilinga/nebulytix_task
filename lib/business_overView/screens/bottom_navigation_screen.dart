import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/business_overView/controller/products_controller.dart';
import 'package:dairyproduct/business_overView/screens/media_screen.dart';
import 'package:dairyproduct/business_overView/screens/order_summary.dart';
import 'package:dairyproduct/business_overView/screens/over_view_home_screen.dart';
import 'package:dairyproduct/business_overView/screens/products_list_screen.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigationScreen extends StatelessWidget {
  BottomNavigationScreen({super.key});

  final ProductsController controller = Get.put(ProductsController());

  final List<Widget> pages = [
    OverViewHomeScreen(),
    ProductListScreen(),
    OrderSummaryScreen(),
    MediaScreen(),
  ];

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

        body: Obx(() {
          return IndexedStack(
            index: controller.selectedIndex.value,
            children: pages,
          );
        }),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(14),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: AppColors.floatingColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  asset: AppImages.homeIcon,
                  label: "Home",
                  index: 0,
                  controller: controller,
                ),
                _NavItem(
                  asset: AppImages.productIcon,
                  label: "Products",
                  index: 1,
                  controller: controller,
                ),
                _NavItem(
                  asset: AppImages.orderIcon,
                  label: "Orders",
                  index: 2,
                  controller: controller,
                ),
                _NavItem(
                  asset: AppImages.donationIcon,
                  label: "Donations",
                  index: 3,
                  controller: controller,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String asset;
  final String label;
  final int index;
  final ProductsController controller;

  const _NavItem({
    required this.asset,
    required this.label,
    required this.index,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      behavior: HitTestBehavior.opaque,
      child: Obx(() {
        final bool isActive = controller.selectedIndex.value == index;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgCommonWidget(
              asset: asset,
              width: 24,
              height: 24,
              color: isActive ? AppColors.appBarGreen : Colors.black,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isActive ? AppColors.appBarGreen : Colors.black,
              ),
            ),
          ],
        );
      }),
    );
  }
}
