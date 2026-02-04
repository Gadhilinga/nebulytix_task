import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_constants.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:flutter/material.dart';

class OrdersGridScreen extends StatelessWidget {
  const OrdersGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: AppConstants.gridItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.3,
      ),
      itemBuilder: (context, index) {
        final item = AppConstants.gridItems[index];

        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color.fromARGB(255, 242, 242, 242)
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: item["colors"],
            ),
          ),
          child: index < 2 ? _imageCard(item, index) : _countCard(item, index),
        );
      },
    );
  }

  // 🔹 FIRST TWO CARDS (IMAGE ON RIGHT)
  Widget _imageCard(Map<String, dynamic> item, int index) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item["title"],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(item["subtitle"], style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
        SvgCommonWidget(
          asset: index == 0 ? AppImages.productBag : AppImages.giftIcon,
          width: 90,
          height: 90,
        ),
      ],
    );
  }

  // 🔹 REMAINING CARDS (COUNT + ARROW)
  Widget _countCard(Map<String, dynamic> item, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 LEFT TEXT
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item["title"],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(item["subtitle"], style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),

        // 🔹 RIGHT SIDE
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // TOP RIGHT AVATAR
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: index == 2
                      ? AppColors.appBarGreen
                      : index == 3
                      ? Colors.orange
                      : index == 4
                      ? Colors.blue
                      : index == 5
                      ? Colors.red
                      : Colors.grey, 
                  width: 2,
                ),

                color: Colors.white,
              ),
              alignment: Alignment.center,
              child: Text(
                item["count"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // BOTTOM RIGHT ARROW
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ],
    );
  }
}
