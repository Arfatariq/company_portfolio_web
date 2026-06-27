import 'package:flutter/material.dart';

class ServicesWidget extends StatefulWidget {
  const ServicesWidget({super.key});

  @override
  State<ServicesWidget> createState() => _ServicesWidgetState();
}

class _ServicesWidgetState extends State<ServicesWidget> {
  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final bool isMobile = width < 650;
        final bool isTablet = width >= 650 && width < 1100;

        double scale(double s) {
          if (isMobile) return s * (width / 400).clamp(0.8, 1.0);
          if (isTablet) return s * (width / 900).clamp(0.9, 1.1);
          return s * (width / 1400).clamp(1.0, 1.2);
        }

        final List<Map<String, dynamic>> services = [
          {
            "icon": Icons.satellite_alt,
            "title": "Product To Satellite",
            "description":
                "We deliver top-tier satellite connectivity solutions...",
          },
          {
            "icon": Icons.business_center,
            "title": "Business For Network",
            "description": "We build powerful and secure business networks...",
          },
          {
            "icon": Icons.computer,
            "title": "Computer Of Solution",
            "description": "We design customized computer software systems...",
          },
        ];

        const imageUrl =
            "https://media.istockphoto.com/id/1987969418/photo/multiethnic-colleagues-standing-around-the-laptop-finishing-important-job.jpg?s=612x612&w=0&k=20&c=tE8YuvKAJ6aVsyVpqoZ2TLqJk5o0NT2eF_dlydHWjZI=";

        return Container(
          width: double.infinity,
          color: Colors.white,
          padding: EdgeInsets.symmetric(vertical: scale(24)),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isMobile
                    ? width * 0.95
                    : (isTablet ? width * 0.9 : width * 0.8),
              ),
            
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text(
                          "What We Do",
                          style: TextStyle(
                            color: Colors.amber,
                            fontSize: scale(16),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: scale(6)),
                        Text(
                          "We High Service That Stand",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: scale(26),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: scale(20)),
                      ],
                    ),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
                        crossAxisSpacing: scale(25),
                        mainAxisSpacing: scale(25),
                        childAspectRatio:
                            isMobile ? 1.2 : (isTablet ? 0.9 : 0.8),
                      ),
                      itemCount: services.length,
                      itemBuilder: (context, index) {
                        final service = services[index];
                        return _hoverServiceItem(
                          icon: service["icon"],
                          title: service["title"],
                          description: service["description"],
                          imageUrl: imageUrl,
                          scale: scale,
                          isMobile: isMobile,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _hoverServiceItem({
    required IconData icon,
    required String title,
    required String description,
    required String imageUrl,
    required double Function(double) scale,
    bool isMobile = false,
  }) {
    ValueNotifier<bool> cardHovered = ValueNotifier(false);
    ValueNotifier<bool> titleHovered = ValueNotifier(false);

    return MouseRegion(
      onEnter: (_) => cardHovered.value = true,
      onExit: (_) => cardHovered.value = false,
      cursor: SystemMouseCursors.click,
      child: ValueListenableBuilder<bool>(
        valueListenable: cardHovered,
        builder: (context, isHovered, _) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()..scale(isHovered ? 1.02 : 1.0),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isHovered ? 0.25 : 0.1),
                blurRadius: scale(isHovered ? 16 : 8),
                offset: Offset(0, scale(6)),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(0),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        SizedBox(
                          height: scale(isMobile ? 180 : 240),
                          width: double.infinity,
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),

                      
                        Positioned(
                          top: scale(12),
                          left: scale(12),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isHovered
                                  ? Colors.amber
                                  : Colors.black.withOpacity(0.85),
                              border: Border.all(
                                color: Colors.white,
                                width: scale(5),
                              ),
                            ),
                            padding: EdgeInsets.all(scale(10)),
                            child: Icon(
                              icon,
                              color: Colors.white,
                              size: scale(30),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: EdgeInsets.all(scale(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MouseRegion(
                            onEnter: (_) => titleHovered.value = true,
                            onExit: (_) => titleHovered.value = false,
                            cursor: SystemMouseCursors.click,
                            child: ValueListenableBuilder<bool>(
                              valueListenable: titleHovered,
                              builder: (context, isTitleHovered, _) {
                                return AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 200),
                                  style: TextStyle(
                                    fontSize: scale(18),
                                    fontWeight: FontWeight.bold,
                                    color: isTitleHovered
                                        ? Colors.amber
                                        : Colors.black,
                                  ),
                                  child: Text(title),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: scale(6)),
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: scale(16),
                              color: Colors.black87,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: scale(8)),
                        ],
                      ),
                    ),
                  ],
                ),

                if (isHovered)
                  Positioned(
                    bottom: -scale(20),
                    right: -scale(25),
                    child: SizedBox(
                      width: scale(100),
                      height: scale(60),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _interlockedRing(scale, Colors.amber, 10, 0),
                          _interlockedRing(scale, Colors.black, scale(30), 0),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _interlockedRing(
      double Function(double) scale, Color color, double left, double top) {
    return Transform.translate(
      offset: Offset(left, top),
      child: Container(
        width: scale(50),
        height: scale(50),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: scale(5)),
        ),
      ),
    );
  }
}
