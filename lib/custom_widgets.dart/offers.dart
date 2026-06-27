import 'dart:math' as math;
import 'package:flutter/material.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  int hoveredIndex = -1;
  bool buttonHover = false;

  final List<Map<String, String>> services = [
    {
      'image':
          'https://www.shutterstock.com/image-photo/economist-portrait-business-man-arms-600nw-2336845735.jpg',
      'title': 'Team Service',
      'subtitle': 'Professional support and guidance.'
    },
    {
      'image':
          'https://c8.alamy.com/comp/PJ5JR5/young-male-employee-working-in-the-office-PJ5JR5.jpg',
      'title': 'Tech Services',
      'subtitle': 'Advanced technical solutions.'
    },
    {
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3A1yzulml2UhTWv4pIMyPtYBqaGQzMK7-9A&s',
      'title': 'Smart Version',
      'subtitle': 'Innovative modern updates.'
    },
    {
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3A1yzulml2UhTWv4pIMyPtYBqaGQzMK7-9A&s',
      'title': 'Service Solution',
      'subtitle': 'Reliable and complete solutions.'
    },
  ];

  @override
  Widget build(BuildContext context) {

    final List<double> yOffsets = [0.0, -50.0, 0.0, 0.0];

    return Container(
      color: Colors.grey[100],
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Stack(
        alignment: Alignment.center,
        children: [
     
          Positioned.fill(
            child: CustomPaint(
              painter: DottedWavePainter(),
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 1.5),
                  borderRadius: BorderRadius.circular(6),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: const Text(
                  "WHAT WE DO",
                  style: TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "We Offer High Services",
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 70),

           
              Wrap(
                spacing: 70,
                runSpacing: 60,
                alignment: WrapAlignment.center,
                children: List.generate(services.length, (index) {
                  final service = services[index];
                  return Column(
                    children: [
                      MouseRegion(
                        onEnter: (_) => setState(() => hoveredIndex = index),
                        onExit: (_) => setState(() => hoveredIndex = -1),
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                       
                            Container(
                              width: 190,
                              height: 190,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 6,
                                ),
                                image: DecorationImage(
                                  image: NetworkImage(service['image']!),
                                  fit: BoxFit.cover,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 8,
                                    offset: Offset(0, 3),
                                  )
                                ],
                              ),
                            ),

                       
                            Transform.translate(
                              offset: Offset(-100, yOffsets[index]),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                height: 50, 
                                width: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: hoveredIndex == index
                                      ? Colors.amber
                                      : Colors.black,
                                 
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 01}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        service['title']!,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        service['subtitle']!,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 70),

              MouseRegion(
                onEnter: (_) => setState(() => buttonHover = true),
                onExit: (_) => setState(() => buttonHover = false),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
                  decoration: BoxDecoration(
                    color: buttonHover ? Colors.black : Colors.amber,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "View More Services",
                        style: TextStyle(
                          color: buttonHover ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.arrow_forward,
                          color: buttonHover ? Colors.white : Colors.black),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DottedWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final dotPaint = Paint()..color = Colors.amber;
    const double amplitude = 20.0;
    const double frequency = 2 * math.pi / 300;
    final double yCenter = size.height * 0.47;
    const double spacing = 12.0;
    const double radius = 2.0;

    final double startX = size.width * 0.12;
    final double endX = size.width * 0.88;

    for (double x = startX; x < endX; x += spacing) {
      final double y = yCenter + amplitude * math.sin(x * frequency);
      canvas.drawCircle(Offset(x, y), radius, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
