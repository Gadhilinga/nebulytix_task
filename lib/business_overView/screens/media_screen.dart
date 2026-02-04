import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/business_overView/controller/products_controller.dart';
import 'package:dairyproduct/business_overView/screens/live_screen.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> {
  final ProductsController controller = Get.put(ProductsController());
final List<String> dairyBanners = [
  "https://img.freepik.com/free-vector/farm-milk-poster_1284-74094.jpg?semt=ais_hybrid&w=740&q=80",
  "https://img.freepik.com/premium-vector/cow-farm-producing-natural-milk-background-beautiful-scenery_175103-1374.jpg?semt=ais_hybrid&w=740&q=80",
  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5L_Xpn1kF-HhIEeuMNX7V8DGDAopDfxtegA&s",
];


  @override
  void initState() {
    super.initState();
    controller.selectedTab.value = 0;
  }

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
            "Media",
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
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _topTabs(),
              const SizedBox(height: 16),

              ///  TAB CONTENT
              Expanded(
                child: Obx(() {
                  // MEDIA TAB
                  if (controller.selectedTab.value == 0) {
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          _uploadSection(),
                          const SizedBox(height: 16),
                          _bannerSection(),
                          const SizedBox(height: 20),
                          _videoSection(),
                        ],
                      ),
                    );
                  }
                  // LIVE TAB
                  else if (controller.selectedTab.value == 1) {
                    return const LiveScreen();
                  }
                  // VISIT TAB
                  else {
                    return const Center(
                      child: Text(
                        "Visit Screen",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topTabs() {
    return Obx(() {
      final titles = ["Media", "Live", "Visit"];

      return Row(
        children: List.generate(3, (index) {
          final isActive = controller.selectedTab.value == index;

          return Expanded(
            child: GestureDetector(
              onTap: () => controller.selectedTab.value = index,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF0A8F4D)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isActive ? Colors.transparent : Colors.grey,
                  ),
                ),
                child: Text(
                  titles[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }),
      );
    });
  }

  Widget _uploadSection() {
    return Row(
      children: [
        Expanded(
          child: _dottedBox(
            icon: Icons.image,
            title: "Upload Banner",
            onTap: () {},
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _dottedBox(
            icon: Icons.videocam,
            title: "Upload Video",
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _dottedBox({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromARGB(255, 196, 195, 195)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _bannerSection() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Banner section",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              InkWell(
                onTap: () =>
                    controller.deleteImage(controller.currentBannerIndex.value),

                child: SvgCommonWidget(asset: AppImages.deleteIcon),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Stack(
            children: [
              SizedBox(
                height: 160,
                child: PageView.builder(
                  itemCount: dairyBanners.length,
                  onPageChanged: (i) => controller.currentBannerIndex.value = i,
                  itemBuilder: (_, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey.shade300,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          dairyBanners[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),

              /// DOTS
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    controller.bannerImages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: controller.currentBannerIndex.value == index
                            ? const Color(0xFF0A8F4D)
                            : Colors.grey.shade300,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  // ---------------- VIDEO SECTION ----------------
  Widget _videoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Video section",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SvgCommonWidget(asset: AppImages.deleteIcon),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.grey.shade300,
          ),
          child: const Center(child: Icon(Icons.play_circle_fill, size: 60)),
        ),
      ],
    );
  }
}
