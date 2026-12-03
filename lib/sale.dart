import 'package:flutter/material.dart';

class SaleDeal {
  final String title;
  final String discount;
  final String subtitle1;
  final String subtitle2;
  final String imagePath;
  final Color badgeColor;

  const SaleDeal({
    required this.title,
    required this.discount,
    required this.subtitle1,
    required this.subtitle2,
    required this.imagePath,
    required this.badgeColor,
  });
}

class Sale extends StatelessWidget {
  const Sale({Key? key}) : super(key: key);

  final List<SaleDeal> _deals = const [
    SaleDeal(
      title: 'Gordon Ramsay Street Pizza',
      discount: '\$3.00 OFF',
      subtitle1: 'Pickup Service Special',
      subtitle2: 'Unlimited coupons this month',
      imagePath: 'asset/img/pizza.jpeg',
      badgeColor: Colors.red,
    ),
    SaleDeal(
      title: 'Pizza Alvolo All Menu',
      discount: '\$4.00 OFF',
      subtitle1: 'Spring Special Pizza Deal',
      subtitle2: 'Cool discounts on all pizzas',
      imagePath: 'asset/img/food1.jpeg',
      badgeColor: Colors.blue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Text(
                      "Today's Discounts",
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_circle_down,
                      size: 28.0,
                      color: Colors.red,
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {},
                  child: const Row(
                    children: [
                      Text(
                        'See All',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 13.0,
                        color: Colors.grey,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Deals List
          SizedBox(
            height: 170.0,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              physics: const BouncingScrollPhysics(),
              itemCount: _deals.length,
              itemBuilder: (context, index) {
                final deal = _deals[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Claimed ${deal.discount} at ${deal.title}')),
                      );
                    },
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      width: 280.0,
                      height: 170.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          children: [
                            Image.asset(
                              deal.imagePath,
                              width: 280.0,
                              height: 170.0,
                              fit: BoxFit.cover,
                            ),
                            Container(
                              width: 280.0,
                              height: 170.0,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                            Positioned(
                              top: 12.0,
                              left: 16.0,
                              child: Icon(
                                Icons.gif_box_sharp,
                                color: deal.badgeColor,
                                size: 28,
                              ),
                            ),
                            Positioned(
                              top: 40.0,
                              left: 16.0,
                              right: 16.0,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    deal.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    deal.discount,
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    deal.subtitle1,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  Text(
                                    deal.subtitle2,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


