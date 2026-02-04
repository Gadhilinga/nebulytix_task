import 'package:dairyproduct/business_overView/controller/products_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final ProductsController controller = Get.put(ProductsController());

  @override
  void initState() {
    super.initState();
    controller.startSequence(this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBarGreen,
      body: Center(
        child: Obx(() {
          final step = controller.step.value;

          if (step == 0) return const SizedBox();

          if (step == 1 || step == 2) {
            return FadeTransition(
              opacity: step == 2
                  ? controller.blinkAnimation
                  : const AlwaysStoppedAnimation(1),
              child: SvgCommonWidget(
                asset: AppImages.splashIcon,
                width: 80,
                height: 80,
                color: Colors.white,
              ),
            );
          }

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgCommonWidget(
                asset: AppImages.splashIcon,
                width: 60,
                height: 60,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              SvgCommonWidget(
                asset: AppImages.dairyProducTextIcon,
                height: 40,
                color: Colors.white,
              ),
            ],
          );
        }),
      ),
    );
  }
}
