import 'dart:async';

import 'package:dairyproduct/app_constants.dart';
import 'package:dairyproduct/business_overView/screens/bottom_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsController extends GetxController {
  final searchText = ''.obs;

  final products = <Map<String, dynamic>>[].obs;
  final filteredProducts = <Map<String, dynamic>>[].obs;
  final selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    products.assignAll(AppConstants.products);
    filteredProducts.assignAll(AppConstants.products);
  }

  void onSearch(String query) {
    searchText.value = query;

    if (query.isEmpty) {
      filteredProducts.assignAll(products);
    } else {
      filteredProducts.assignAll(
        products.where(
          (item) => item["name"].toString().toLowerCase().contains(
            query.toLowerCase(),
          ),
        ),
      );
    }
  }

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  var selectedTab = 0.obs;
  var currentBannerIndex = 0.obs;

  RxList<String> bannerImages = <String>[].obs;

  void changeMediaTab(int index) {
    selectedTab.value = index;
  }

  void addImage(String path) {
    bannerImages.add(path);
  }

  void deleteImage(int index) {
    bannerImages.removeAt(index);
    if (currentBannerIndex.value >= bannerImages.length) {
      currentBannerIndex.value = 0;
    }
  }

  var step = 0.obs; // 0 → blank, 1 → icon, 2 → blink, 3 → icon + text

  late AnimationController blinkController;
  late Animation<double> blinkAnimation;

  void startSequence(TickerProvider vsync) {
    blinkController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 700),
    );

    blinkAnimation = Tween<double>(begin: 0.4, end: 1).animate(
      CurvedAnimation(parent: blinkController, curve: Curves.easeInOut),
    );

    // Step 1: blank green
    Timer(const Duration(milliseconds: 300), () {
      step.value = 1;
    });

    // Step 2: icon visible
    Timer(const Duration(milliseconds: 700), () {
      step.value = 2;
      blinkController.repeat(reverse: true);
    });

    // Step 3: icon + text
    Timer(const Duration(milliseconds: 1400), () {
      blinkController.stop();
      step.value = 3;
    });

    // Navigate to home
    Timer(const Duration(milliseconds: 2200), () {
      
      Get.off(() => BottomNavigationScreen());
    });
  }

  @override
  void onClose() {
    blinkController.dispose();
    super.onClose();
  }
}
