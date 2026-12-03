import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart' hide CarouselController;

class LatestItem {
  final String title;
  final String imagePath;
  final String rating;
  final String deliveryFee;
  final String openTime;
  final String? coupon;

  const LatestItem({
    required this.title,
    required this.imagePath,
    required this.rating,
    required this.deliveryFee,
    required this.openTime,
    this.coupon,
  });
}

class Latest extends StatefulWidget {
  const Latest({Key? key}) : super(key: key);

  @override
  State<Latest> createState() => _LatestState();
}

class _LatestState extends State<Latest> {
  final List<int> bannerItem = [1, 2, 3, 4, 5];

  final List<LatestItem> _recentItems = const [
    LatestItem(
      title: 'Fusion Sweet & Sour Pork',
      imagePath: 'asset/img/food1.jpeg',
      rating: '5.0',
      deliveryFee: '\$2.00',
      openTime: 'Today at 4:00 PM',
    ),
    LatestItem(
      title: 'Toreore Crispy Chicken',
      imagePath: 'asset/img/food2.jpeg',
      rating: '4.9',
      deliveryFee: '\$3.00',
      openTime: 'Today at 4:37 PM',
      coupon: '\$2.00 OFF',
    ),
    LatestItem(
      title: 'Gamdong Spicy Beef Stew',
      imagePath: 'asset/img/food3.jpeg',
      rating: '4.9',
      deliveryFee: '\$0 ~ \$2.00',
      openTime: 'Open Now',
      coupon: '\$3.00 OFF',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Text(
                      'Recently Ordered',
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.history, color: Color(0xFF2AC1BC), size: 22),
                  ],
                ),
                InkWell(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Navigating to Order History')),
                    );
                  },
                  child: const Row(
                    children: [
                      Text(
                        'Order History',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13.0,
                          color: Colors.grey,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 13.0,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Horizontal Restaurant Cards
          SizedBox(
            height: 290.0,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              physics: const BouncingScrollPhysics(),
              itemCount: _recentItems.length,
              itemBuilder: (context, index) {
                final item = _recentItems[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Selected ${item.title}')),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: 210.0,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image with Status Badge
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                child: Image.asset(
                                  item.imagePath,
                                  width: 210.0,
                                  height: 150.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Container(
                                width: 210.0,
                                height: 150.0,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                                  gradient: LinearGradient(
                                    colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.7),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item.openTime,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Details
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: const TextStyle(
                                          fontSize: 15.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, color: Colors.amber, size: 16),
                                        const SizedBox(width: 2),
                                        Text(
                                          item.rating,
                                          style: const TextStyle(
                                            fontSize: 13.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Text(
                                      'Delivery ',
                                      style: TextStyle(fontSize: 12.0, color: Colors.grey),
                                    ),
                                    Text(
                                      item.deliveryFee,
                                      style: const TextStyle(fontSize: 12.0, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                                if (item.coupon != null) ...[
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.shade50,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(color: Colors.orange.shade200),
                                    ),
                                    child: Text(
                                      item.coupon!,
                                      style: TextStyle(
                                        fontSize: 10.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepOrange.shade700,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Vertical Mini Carousel Slider Banner
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: CarouselSlider(
              items: bannerItem.map((i) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'asset/img/image$i.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                viewportFraction: 1,
                scrollDirection: Axis.vertical,
                autoPlay: true,
                height: 100.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

