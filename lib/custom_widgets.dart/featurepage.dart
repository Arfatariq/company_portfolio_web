import 'package:flutter/material.dart';

final List<Map<String, dynamic>> featureList = [
  {
    "icon": Icons.computer,
    "title": "Business Network",
    "subtitle": "Latest IT solutions",
  },
  {
    "icon": Icons.security,
    "title": "Secure Data",
    "subtitle": "Protection guaranteed",
  },
  {
    "icon": Icons.support_agent,
    "title": "24/7 Support",
    "subtitle": "Always available",
  },
];

class FeaturePage extends StatefulWidget {
  const FeaturePage({super.key});

  @override
  State<FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<FeaturePage> {
  int hoveredIndex = -1;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return SingleChildScrollView(
      child: Container(
        width: size.width,
        color: Colors.brown.shade700,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 60, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Heading
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.donut_large, color: Colors.amber, size: 28),
                  SizedBox(width: 8),
                  Text(
                    "What We Offer",
                    style: TextStyle(
                        color: Colors.amber,
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "What We Do",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 28 : 38,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 50),

              // Feature containers
              isMobile
                  ? Column(
                      children: List.generate(
                        featureList.length,
                        (index) => _featureContainer(index, isMobile),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        featureList.length,
                        (index) => _featureContainer(index, isMobile),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureContainer(int index, bool isMobile) {
    final size = MediaQuery.of(context).size;
    final containerWidth = isMobile ? size.width - 40 : 300.0;
    const containerHeight = 400.0;
    final bool isHovered = hoveredIndex == index;

    final feature = featureList[index];

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredIndex = index),
      onExit: (_) => setState(() => hoveredIndex = -1),
      child: Container(
        width: containerWidth,
        margin: EdgeInsets.only(bottom: isMobile ? 30 : 0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Main white container
            Container(
              height: containerHeight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Top image half
                  Container(
                    height: containerHeight / 2,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(15)),
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://cdn.prod.website-files.com/60b550ccbb1a59f65dc28805/679d08d9ed93cb9c981b53c3_661e5dca8eb67f5abfed52b3_CB3mo20ayudarte20imagen20a20mA1s.jpeg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Text bottom half
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          feature["title"],
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          feature["subtitle"],
                          style: TextStyle(
                              color: Colors.grey.shade700, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Top small container with icon
            Positioned(
              top: 10,
              left: 10,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 50,
                width: 60,
                decoration: BoxDecoration(
                  color: isHovered ? Colors.amber : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(
                  feature["icon"],
                  color: isHovered ? Colors.white : Colors.amber,
                  size: 28,
                ),
              ),
            ),

            // Bottom-right half-rounded small containers animation
            Positioned(
              bottom: -10,
              right: 10,
              child: Row(
                children: List.generate(
                  2,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.only(left: 8),
                    height: 25,
                    width: 40,
                    decoration: BoxDecoration(
                      color: isHovered ? Colors.amber : Colors.white,
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(12),
                        right: Radius.circular(12),
                      ),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
