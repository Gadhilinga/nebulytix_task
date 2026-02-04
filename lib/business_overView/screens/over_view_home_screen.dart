import 'package:dairyproduct/app_colors.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:dairyproduct/business_overView/screens/over_view_chart.dart';
import 'package:dairyproduct/business_overView/widgets/orders_grid_screen.dart';
import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:flutter/material.dart';

class OverViewHomeScreen extends StatelessWidget {
  const OverViewHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        backgroundColor: AppColors.appBarGreen,
        elevation: 0,
        toolbarHeight: 80,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFcyssMbcvEkMiCDu8zrO9VuN-Yy1aW1vycA&s',
            ),
          ),
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "John smith",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Hello sir welcome back",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        actions: [
          SvgCommonWidget(asset: AppImages.proiconsChat),
          SvgCommonWidget(asset: AppImages.notificationIcon),
          const SizedBox(width: 5),
          SvgCommonWidget(asset: AppImages.sunRise),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //  Expanded(
            TextField(
              onChanged: null,
              decoration: InputDecoration(
                hintText: "Search",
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
            SizedBox(height: 10),
            // ),
            OverViewChart(),
            SizedBox(height: 20),
            OrdersGridScreen(),
          ],
        ),
      ),
    );
  }
}
