import 'package:flutter/material.dart';

class CompanyExperiencePage extends StatelessWidget {
  final String imageUrl;

  const CompanyExperiencePage({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;

    return Container(
      color: Colors.black,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 25),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLeftSection(),
                const SizedBox(height: 30),
                _buildRightImages(size),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(flex: 2, child: _buildLeftSection()),
                const SizedBox(width: 30),
                Expanded(flex: 2, child: _buildRightImages(size)),
              ],
            ),
    );
  }

  Widget _buildLeftSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.circle, color: Colors.orange, size: 10),
            SizedBox(width: 8),
            Text(
              "ABOUT OUR COMPANY",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        const Text(
          "About 26+ Experience Hands\nSuch As Front Admin",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "In job gives you handcrafted options such as front admin reviews or "
          "email notifications. It also gives employer management for apps and social media area.",
          style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.5),
        ),
        const SizedBox(height: 30),

        _buildServiceList(),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildFeatureBox(Icons.build, "Service"),
            const SizedBox(width: 15),
            _buildFeatureBox(Icons.support_agent, "Support"),
            const SizedBox(width: 15),
            _buildFeatureBox(Icons.analytics, "Analysis"),
          ],
        ),
      ],
    );
  }


  Widget _buildServiceList() {
    final services = [
      "Marketing Software It.",
      "Strategy Software It.",
      "Analysis Software It."
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(services.length, (index) {
        return Stack(
          children: [
            if (index < services.length - 1)
              Positioned(
                left: 9,
                top: 25,
                bottom: 0,
                child: Container(
                  width: 2,
                  color: Colors.orange,
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle, color: Colors.orange, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          services[index],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "We are privileged to work with hundreds of future thinkers. "
                          "It is a long established fact that success comes with vision.",
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              height: 1.5),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }


  Widget _buildRightImages(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 100,
          height: 100,
          color: Colors.amber,
          child: const Icon(Icons.headset_mic, color: Colors.black, size: 50),
        ),
        const SizedBox(height: 20),

       
        Container(
          width: double.infinity,
          height: isSmall(size) ? 260 : 380,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 8),
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  
  bool isSmall(Size size) => size.width < 600;


  Widget _buildFeatureBox(IconData icon, String label) {
    return Container(
      height: 110,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
