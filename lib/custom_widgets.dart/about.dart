
import 'package:flutter/material.dart';

class AboutSection extends StatefulWidget {
  final Size size;
  const AboutSection({super.key, required this.size});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  int hoveredIndex = -1;
  bool arrowHover = false;

  final features = [
    {"icon": Icons.computer, "title": "Business Network"},
    {"icon": Icons.security, "title": "60 For Mobiles"},
  ];

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final isMobile = size.width < 900;

    return Container(
      width: size.width,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 80),
        child: isMobile
            ? Column(
                children: [
                  _leftImages(isMobile),
                  const SizedBox(height: 40),
                  _rightText(isMobile),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _leftImages(isMobile),
                  const SizedBox(width: 30),
                  _rightText(isMobile),
                ],
              ),
      ),
    );
  }

  Widget _leftImages(bool isMobile) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _imageBox(
          'https://media.istockphoto.com/id/2148674008/photo/successful-team-of-business-people-smiling-at-the-camera-in-a-startup-office.jpg?s=612x612&w=0&k=20&c=8x8iDCvkNE_4wTNh6DxMJEdOm7zp0OOCp-KzrdpYPF4=',
        ),
        const SizedBox(height: 15),
        _imageBox(
          'https://www.immerse.education/wp-content/uploads/2024/04/group-of-people-at-work.webp',
        ),
      ],
    );
  }

  Widget _imageBox(String url) {
    return Container(
      height: 220,
      width: 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(0),
        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
    );
  }

  Widget _rightText(bool isMobile) {
    return SizedBox(
      width: isMobile ? double.infinity : 500,
      child: Column(
        crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          const Text(
            "ABOUT OUR COMPANY",
            style: TextStyle(
              color: Colors.amber,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),

          const Text(
            "About 26+ Years of Experience\nHands in Front & Admin",
            style: TextStyle(
              color: Colors.black,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 15),
          const Text(
            "We empower businesses through smart, scalable, and reliable IT "
            "solutions designed to drive success and digital growth. It also gives employer management apps.",
            style: TextStyle(
              color: Colors.black54,
              fontSize: 16,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 40),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: List.generate(
                  features.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: _featureBox(features[index], isMobile, index),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Stacked container (width reduced)
              SizedBox(
                width:120,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Container(
                      height: 240,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 50,
                            
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(0),
                                topRight: Radius.circular(0),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Perfect Job",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 120,
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(0),

                                bottomRight: Radius.circular(0),
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "Providing the best business & digital\nsolutions for your success.",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  height: 1.4,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Positioned(
                      bottom: 10,
                      child: MouseRegion(
                        onEnter: (_) => setState(() => arrowHover = true),
                        onExit: (_) => setState(() => arrowHover = false),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: arrowHover ? Colors.white : Colors.amber,
                            shape: BoxShape.circle,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.arrow_forward,
                            color: arrowHover ? Colors.amber : Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _tick("Employer Management"),
              _tick("Deployment Services"),
              _tick("Media in the Solution"),
            ],
          ),
          const SizedBox(height: 25),
          Container(height: 2, color: Colors.black12, width: double.infinity),
          const SizedBox(height: 20),

          Row(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.person, size: 40, color: Colors.amber),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
               children: const [
                Text(
                    "Habib Altaf",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Co-Founder",
                    style: TextStyle(color: Colors.black54, fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _tick(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.amber, size: 20),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 16, color: Colors.black)),
        ],
      ),
    );
  }

  Widget _featureBox(Map<String, dynamic> feature, bool isMobile, int index) {
    final bool isHovered = hoveredIndex == index;

    return MouseRegion(
      onEnter: (_) => setState(() => hoveredIndex = index),
      onExit: (_) => setState(() => hoveredIndex = -1),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Always grey base box
          Container(
            height: 120,
            width: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                feature["title"],
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          // Only the circular icon changes on hover
          Positioned(
            bottom: -25,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color: isHovered ? Colors.amber : Colors.black,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(
                feature["icon"],
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
