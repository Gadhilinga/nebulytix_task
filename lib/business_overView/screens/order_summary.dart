import 'package:dairyproduct/app_colors.dart';

import 'package:flutter/material.dart';

class OrderSummaryScreen extends StatefulWidget {
  const OrderSummaryScreen({super.key});

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  /// Image URLs
  final List<String> cowImages = [
    'https://media.istockphoto.com/id/496397741/photo/typical-dutch-red-and-white-milk-cow.jpg?s=612x612&w=0&k=20&c=juTog_zRhJIQa0sOUcwk5WH1AM3PRxhlvsIm4dywzK8=',
    'https://images.unsplash.com/photo-1558788353-f76d92427f16?auto=format&fit=crop&w=500&q=60',
    'https://images.unsplash.com/photo-1601758123927-4c8f4d0bbce3?auto=format&fit=crop&w=500&q=60',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A8F4D),
        centerTitle: true,
        title: const Text(
          'Cow Rent',
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Order summary',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Created On 28 Dec 2025, 5:00AM',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Image Slider
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: AppColors.appBg,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: cowImages.length,
                    onPageChanged: (index) {
                      setState(() => currentIndex = index);
                    },
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            cowImages[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),

                  /// Arrow
                  Positioned(
                    right: 12,
                    top: 80,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  /// Dots
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        3,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          width: currentIndex == index ? 10 : 8,
                          height: currentIndex == index ? 10 : 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == index
                                ? Colors.black
                                : Colors.grey.shade300,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Order Details Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: AppColors.appBg,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  _rowItem(
                    'Order Id',
                    '#7569229657',
                    'Delivered On',
                    '28 Dec 2025, 7:46AM',
                  ),
                  _rowItem(
                    'Person Name',
                    'Tony Stark',
                    'Contact Number',
                    '1234567890',
                  ),
                  _rowItem(
                    'Order Type',
                    'Cow rent',
                    'Delivery Instructions',
                    'Don’t Ring the bell.',
                  ),
                  _rowItem('Date', '1/1/2026', 'Time', '6:00 AM - 8:00 AM'),
                  _rowItem('House Type', 'Individual', 'Cow Type', 'White'),
                  _rowItem(
                    'Payment Method',
                    'UPI Payment',
                    'Transaction Id',
                    '1234567890',
                  ),
                  _rowItem('Floor', '04', 'Total Amount', '₹390/-'),

                  const Divider(height: 24),

                  _rowItem(
                    'Shipping Address',
                    'Gachibowli, Hyderabad\nSector 1, Pr prime',
                    'Billing Address',
                    'Gachibowli, Hyderabad\nSector 1, Pr prime',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowItem(String t1, String v1, String t2, String v2) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _info(t1, v1)),
          const SizedBox(width: 12),
          Expanded(child: _info(t2, v2)),
        ],
      ),
    );
  }

  Widget _info(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
