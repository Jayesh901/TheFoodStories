import 'package:flutter/material.dart';

class Bottom extends StatelessWidget {
  const Bottom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Banner Section
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('\$2.00 Coupon Collected!')),
              );
            },
            child: Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 110.0,
                  child: Image.asset('asset/img/bottom1.jpeg', fit: BoxFit.cover),
                ),
                Container(
                  width: double.infinity,
                  height: 110.0,
                  color: Colors.black.withOpacity(0.35),
                ),
                Positioned(
                  top: 20.0,
                  left: 20.0,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Time to harvest your coupons!',
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.white70,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '\$2.00 Coupon ',
                            style: TextStyle(
                              color: Colors.amber,
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'is waiting for you',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Positioned(
                  top: 32,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'COLLECT',
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Footer Links Section
          Container(
            color: const Color(0xFFF8F9FA),
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _footerLink(context, 'Business Info'),
                    const Text('|', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _footerLink(context, 'Terms of Service'),
                    const Text('|', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _footerLink(context, 'Financial Terms'),
                    const Text('|', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _footerLink(context, 'Privacy Policy', isBold: true),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _footerLink(context, 'Review Policy'),
                    const Text('|', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _footerLink(context, 'Dispute Resolution'),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: const [
                    Text(
                      'TheFoodStories Inc.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.0,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'TheFoodStories Inc. is an e-commerce platform intermediary and not a direct seller.',
                  style: TextStyle(
                    fontSize: 11.0,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'TheFoodStories Inc. holds no direct liability for product transactions between buyers and merchants.',
                  style: TextStyle(
                    fontSize: 11.0,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _footerLink(BuildContext context, String title, {bool isBold = false}) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opened $title')),
        );
      },
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12.0,
          color: isBold ? Colors.black : Colors.grey.shade700,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

