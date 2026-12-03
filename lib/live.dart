import 'package:flutter/material.dart' hide CarouselController;

class LiveItem {
  final String title;
  final String mainImage;
  final String thumbImage;
  final String viewers;
  final String badgeText;
  final String itemName;
  final String discount;
  final String price;

  const LiveItem({
    required this.title,
    required this.mainImage,
    required this.thumbImage,
    required this.viewers,
    required this.badgeText,
    required this.itemName,
    required this.discount,
    required this.price,
  });
}

class Live extends StatefulWidget {
  const Live({Key? key}) : super(key: key);

  @override
  State<Live> createState() => _LiveState();
}

class _LiveState extends State<Live> {
  final List<LiveItem> _liveItems = const [
    LiveItem(
      title: 'Giant King Strawberries!',
      mainImage: 'asset/img/strawberry.jpeg',
      thumbImage: 'asset/img/strawberry.jpeg',
      viewers: '10,959',
      badgeText: 'Limited Offer',
      itemName: 'Nonsan King Strawberries 350g',
      discount: '29%',
      price: '\$11.90',
    ),
    LiveItem(
      title: 'Up to 37% OFF Mr. Pizza!',
      mainImage: 'asset/img/pizza.jpeg',
      thumbImage: 'asset/img/pizza.jpeg',
      viewers: '10,394',
      badgeText: 'Limited Offer',
      itemName: 'Pork Cutlet 1kg / Special Combo',
      discount: '27%',
      price: '\$9.90',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 20.0, bottom: 20.0),
      child: Column(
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
                      'TheFoodStories Live Shopping',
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
                  child: Row(
                    children: const [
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

          // Horizontal ListView of Live Streams
          SizedBox(
            height: 440.0,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              physics: const BouncingScrollPhysics(),
              itemCount: _liveItems.length,
              itemBuilder: (context, index) {
                final item = _liveItems[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Joined stream: ${item.title}')),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main Video Image Card
                        Container(
                          width: 250.0,
                          height: 330.0,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Stack(
                              children: [
                                Image.asset(
                                  item.mainImage,
                                  width: 250.0,
                                  height: 330.0,
                                  fit: BoxFit.fill,
                                ),
                                // Viewer Counter Badge
                                Positioned(
                                  top: 10.0,
                                  left: 12.0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.person,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          item.viewers,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Play Button Icon Overlay
                                Positioned(
                                  top: 110,
                                  left: 85,
                                  child: CircleAvatar(
                                    radius: 40,
                                    backgroundColor: Colors.black.withValues(alpha: 0.4),
                                    child: const Icon(
                                      Icons.play_arrow,
                                      size: 60,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                // Limited Offer Badge
                                Positioned(
                                  top: 250,
                                  left: 12,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.red,
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    child: Text(
                                      item.badgeText,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12.0,
                                      ),
                                    ),
                                  ),
                                ),
                                // Stream Title
                                Positioned(
                                  top: 285,
                                  left: 12,
                                  right: 12,
                                  child: Text(
                                    item.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      shadows: [
                                        Shadow(blurRadius: 4, color: Colors.black87),
                                      ],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Sub Product Details Row
                        SizedBox(
                          width: 250.0,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item.thumbImage,
                                  width: 75.0,
                                  height: 75.0,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.itemName,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          item.discount,
                                          style: const TextStyle(
                                            color: Colors.red,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          item.price,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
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


