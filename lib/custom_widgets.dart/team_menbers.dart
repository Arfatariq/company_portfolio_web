import 'package:flutter/material.dart';
import 'dart:async';

class TeamMembersPage extends StatefulWidget {
  const TeamMembersPage({super.key});

  @override
  State<TeamMembersPage> createState() => _TeamMembersPageState();
}

class _TeamMembersPageState extends State<TeamMembersPage> {
  final ScrollController _scrollController = ScrollController();
  final ScrollController _featureScrollController = ScrollController();
  int currentIndex = 0;

  final members = [
    {
      'image':
          "https://www.shutterstock.com/image-photo/economist-portrait-business-man-arms-600nw-2336845735.jpg",
      'name': "Habib Altaf",
      'position': "Co-Founder",
      'email': "altaf@email.com",
      'phone': "+92 300 1234567",
    },
    {
      'image':
          "https://c8.alamy.com/comp/PJ5JR5/young-male-employee-working-in-the-office-PJ5JR5.jpg",
      'name': "Ali Noor",
      'position': "Project Manager",
      'email': "ali@gmail.com",
      'phone': "+92 322 7654321",
    },
    {
      'image':
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3A1yzulml2UhTWv4pIMyPtYBqaGQzMK7-9A&s",
      'name': "Ali Raza",
      'position': "Lead Developer",
      'email': "raza@email.com",
      'phone': "+92 333 9876543",
    },
    {
      'image':
          "https://www.shutterstock.com/image-photo/economist-portrait-business-man-arms-600nw-2336845735.jpg",
      'name': "Saad Khan",
      'position': "Designer",
      'email': "khan@email.com",
      'phone': "+92 345 1112233",
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
    _startFeatureAutoScroll();
  }

  // 🔹 Auto scroll for team cards
  void _startAutoScroll() {
    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_scrollController.hasClients) {
        final nextIndex = (currentIndex + 1) % members.length;
        final offset = nextIndex * 320.0;
        _scrollController.animateTo(offset,
            duration: const Duration(seconds: 1), curve: Curves.easeInOut);
        setState(() => currentIndex = nextIndex);
      }
    });
  }

  // 🔹 Auto scroll for Ecanto boxes
  void _startFeatureAutoScroll() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_featureScrollController.hasClients) {
        final maxScroll = _featureScrollController.position.maxScrollExtent;
        final next = _featureScrollController.offset + 250;
        if (next >= maxScroll) {
          _featureScrollController.animateTo(0,
              duration: const Duration(seconds: 2), curve: Curves.easeInOut);
        } else {
          _featureScrollController.animateTo(next,
              duration: const Duration(seconds: 2), curve: Curves.easeInOut);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "TEAM MEMBERS",
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 20,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Amazing Team Members",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
          ),
          const SizedBox(height: 40),

          // 🔹 Team member cards scroll
          SizedBox(
            height: 430,
            child: ListView.separated(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: members.length,
              separatorBuilder: (_, __) => const SizedBox(width: 20),
              itemBuilder: (context, index) {
                final m = members[index];
                return MemberCard(
                  image: m['image']!,
                  name: m['name']!,
                  position: m['position']!,
                  email: m['email']!,
                  phone: m['phone']!,
                );
              },
            ),
          ),

          const SizedBox(height: 50),

          //  Amber circles (index indicator)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              final isActive = currentIndex % 3 == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.amber, width: 3),
                  color: isActive ? Colors.amber : Colors.transparent,
                ),
              );
            }),
          ),

          const SizedBox(height: 40),

          //  Envato row (auto-scrolls)
          SizedBox(
            height: 90,
            child: ListView.separated(
              controller: _featureScrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              separatorBuilder: (_, __) => const SizedBox(width: 25),
              itemCount: 6,
              itemBuilder: (context, index) => const HoverFeatureBox(),
            ),
          ),
        ],
      ),
    );
  }
}

// MemberCard (unchanged, just the same as before)
class MemberCard extends StatefulWidget {
  final String image, name, position, email, phone;

  const MemberCard({
    super.key,
    required this.image,
    required this.name,
    required this.position,
    required this.email,
    required this.phone,
  });

  @override
  State<MemberCard> createState() => _MemberCardState();
}

class _MemberCardState extends State<MemberCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: Container(
        width: 300,
        margin: const EdgeInsets.only(bottom: 30),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Image container
            ClipRRect(
              borderRadius: BorderRadius.circular(0),
              child: Stack(
                children: [
                  Image.network(
                    widget.image,
                    height: 285,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
if (isHovered) ...[
  AnimatedPositioned(
    duration: const Duration(milliseconds: 800),
    curve: Curves.easeInOut,
    right: -60,
    top: -40,
    child: AnimatedOpacity(
      opacity: isHovered ? 0.9 : 0.0, // darker opacity
      duration: const Duration(milliseconds: 800),
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7), // darker black
          shape: BoxShape.circle,
        ),
      ),
    ),
  ),
  AnimatedPositioned(
    duration: const Duration(milliseconds: 800),
    curve: Curves.easeInOut,
    right: -40,
    top: -80,
    child: AnimatedOpacity(
      opacity: isHovered ? 0.9 : 0.0, // stronger amber visibility
      duration: const Duration(milliseconds: 800),
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: Colors.amber,// richer amber
          shape: BoxShape.circle,
        ),
      ),
    ),
  ),
],

                ],
              ),
            ),

            // Info containers under the images
            Positioned(
              top: 240,
              left: 15,
              right: 15,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                color: Colors.white,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      color: Colors.black,
                      child:
                          const Icon(Icons.add, color: Colors.white, size: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.name,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.position,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(height: 1, width: 100, color: Colors.grey),
                    const SizedBox(height: 10),

                    // Phone + Email row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.phone, size: 12, color: Colors.black54),
                        const SizedBox(width: 5),
                        Text(widget.phone,
                            style: const TextStyle(
                                color: Colors.black, fontSize: 12)),
                        const SizedBox(width: 5),
                        const Icon(Icons.email,
                            size: 18, color: Colors.amber),
                        const SizedBox(width: 5),
                        Text(widget.email,
                            style: const TextStyle(
                                color: Colors.amber, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// hover feature box with ecanto text and auto scroll functionality
class HoverFeatureBox extends StatefulWidget {
  const HoverFeatureBox({super.key});

  @override
  State<HoverFeatureBox> createState() => _HoverFeatureBoxState();
}

class _HoverFeatureBoxState extends State<HoverFeatureBox> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 60,
        width: 260,
        decoration: BoxDecoration(
          border: Border.all(
              color: isHovered ? Colors.amber : Colors.grey, width: 1),
          color: Colors.white,
          boxShadow: isHovered
              ? [const BoxShadow(color: Colors.amberAccent, blurRadius: 10)]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_fire_department,
                color: isHovered ? Colors.amber : Colors.black, size: 36),
            const SizedBox(width: 10),
            Text(
              "Envato",
              style: TextStyle(
                color: isHovered ? Colors.amber : Color.fromARGB(255, 77, 76, 76),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
