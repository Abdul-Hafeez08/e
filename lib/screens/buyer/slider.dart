import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeImageSlider extends StatefulWidget {
  const HomeImageSlider({super.key});

  @override
  State<HomeImageSlider> createState() => _HomeImageSliderState();
}

class _HomeImageSliderState extends State<HomeImageSlider> {
  int _currentIndex = 0;

  // 🖼️ Temporary demo images (later fetch from Firestore)
  final List<String> _images = [
    'https://picsum.photos/800/400?image=10',
    'https://picsum.photos/800/400?image=20',
    'https://picsum.photos/800/400?image=30',
  ];

  // TODO: In future
  // Future<void> _loadImagesFromFirestore() async {
  //   final snapshot = await FirebaseFirestore.instance.collection('adminSlider').get();
  //   _images = snapshot.docs.map((doc) => doc['imageUrl'] as String).toList();
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: _images.map((image) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(15.r),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            );
          }).toList(),
          options: CarouselOptions(
            height: 180.h,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 2),
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            onPageChanged: (index, reason) {
              setState(() => _currentIndex = index);
            },
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _images.asMap().entries.map((entry) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 3.w),
              height: 6.h,
              width: _currentIndex == entry.key ? 18.w : 8.w,
              decoration: BoxDecoration(
                color: _currentIndex == entry.key
                    ? Colors.green
                    : Colors.green.withOpacity(0.3),
                borderRadius: BorderRadius.circular(5.r),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
