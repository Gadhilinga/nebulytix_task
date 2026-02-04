import 'package:dairyproduct/common_widgets/svg_common_widget.dart';
import 'package:dairyproduct/app_images.dart';
import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("View Live", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(children: [Text("Everyone"), Icon(Icons.keyboard_arrow_down)]),
          ],
        ),

        const SizedBox(height: 12),

        _liveCard(image: AppImages.videoCamOne, height: 180),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _liveCard(image: AppImages.videoCamTwo, height: 120),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _liveCard(image: AppImages.videoCamThree, height: 120),
            ),
          ],
        ),
      ],
    );
  }

  Widget _liveCard({required String image, required double height}) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.shade200,
      ),
      child: Center(
        child: SvgCommonWidget(asset: image, width: 80, height: 80),
      ),
    );
  }
}
