import 'package:flutter/material.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double width = size.width;
    double scale(double s) => s * (width / 400).clamp(0.8, 1.2);
    bool isMobile = width < 600;
    bool isTablet = width >= 600 && width < 1000;
    bool isDesktop = width >= 1000;

    return SingleChildScrollView(
      child: Container(
        width: size.width,
        color: const Color(0xFF1C1C1E),
        child: Column(
          children: [
            _buildNewsletterSection(scale, isMobile),
            _buildMainFooterContent(scale, isMobile, isTablet, width),
            _buildSocialIconsSection(scale),
            _buildCopyrightSection(scale),
          ],
        ),
      ),
    );
  }

  static Widget _buildNewsletterSection(double Function(double) scale, bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: scale(60),
        horizontal: scale(isMobile ? 16 : 60),
      ),
      child: Container(
        padding: EdgeInsets.all(scale(20)),
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2D),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: scale(35),
              backgroundColor: Colors.orange,
              child: const Icon(Icons.email_outlined, color: Colors.white),
            ),
            SizedBox(height: scale(15)),
            Text(
              "Newsletter To Connect Our Services In Your Area",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: scale(18),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: scale(15)),
            LayoutBuilder(
              builder: (context, constraints) {
                bool isNarrow = constraints.maxWidth < 500;
                return isNarrow
                    ? Column(
                        children: [
                          _emailField(scale),
                          SizedBox(height: scale(10)),
                          _subscribeButton(scale),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(child: _emailField(scale)),
                          SizedBox(width: scale(10)),
                          _subscribeButton(scale),
                        ],
                      );
              },
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildMainFooterContent(
      double Function(double) scale, bool isMobile, bool isTablet, double width) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: scale(30),
        horizontal: scale(isMobile ? 16 : 60),
      ),
      child: Wrap(
        runSpacing: scale(30),
        spacing: scale(40),
        alignment: WrapAlignment.spaceBetween,
        children: [
          SizedBox(
            width: isMobile ? double.infinity : (isTablet ? width * 0.45 : width * 0.22),
            child: _buildCompanyInfo(scale),
          ),
          SizedBox(
            width: isMobile ? double.infinity : (isTablet ? width * 0.45 : width * 0.18),
            child: _buildListSection("Quick Links", [
              "Best Services",
              "Departments",
              "About Our Company",
              "Business Contact"
            ], scale),
          ),
          SizedBox(
            width: isMobile ? double.infinity : (isTablet ? width * 0.45 : width * 0.22),
            child: _buildContacts(scale),
          ),
          SizedBox(
            width: isMobile ? double.infinity : (isTablet ? width * 0.45 : width * 0.25),
            child: _buildRecentPosts(scale),
          ),
        ],
      ),
    );
  }

  static Widget _buildSocialIconsSection(double Function(double) scale) {
    return Padding(
      padding: EdgeInsets.only(bottom: scale(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _hoverIcon(Icons.facebook, "Facebook", scale),
          _hoverIcon(Icons.email_outlined, "Email", scale),
          _hoverIcon(Icons.linked_camera, "LinkedIn", scale),
          _hoverIcon(Icons.telegram, "Telegram", scale),
        ],
      ),
    );
  }

  static Widget _buildCopyrightSection(double Function(double) scale) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF0F0F10),
      padding: EdgeInsets.symmetric(vertical: scale(12)),
      child: Center(
        child: Text(
          "© ${DateTime.now().year} Nosei | All rights reserved",
          style: TextStyle(color: Colors.white70, fontSize: scale(12)),
        ),
      ),
    );
  }

  static Widget _emailField(double Function(double) scale) {
    return TextField(
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: "Your Email",
        hintStyle: const TextStyle(color: Colors.black54),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: EdgeInsets.symmetric(
          horizontal: scale(16),
          vertical: scale(12),
        ),
      ),
    );
  }

  static Widget _subscribeButton(double Function(double) scale) {
    return Container(
      height: scale(45),
      width: scale(120),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Text(
          "SUBSCRIBE",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  static Widget _buildCompanyInfo(double Function(double) scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.circle, color: Colors.orange, size: 14),
            SizedBox(width: scale(5)),
            Text(
              "Nosei",
              style: TextStyle(
                fontSize: scale(20),
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        SizedBox(height: scale(10)),
        Text(
          "Nemo enim ipsam voluptate quia voluptas sit aspernatur aut odit aut fugit, sed quia magni dolores eos qui ratione.",
          style: TextStyle(color: Colors.white70, fontSize: scale(13)),
        ),
      ],
    );
  }

  static Widget _buildListSection(
      String title, List<String> items, double Function(double) scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: scale(16),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: scale(10)),
        for (var item in items)
          Padding(
            padding: EdgeInsets.only(bottom: scale(5)),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Text(
                "- $item",
                style: TextStyle(color: Colors.white70, fontSize: scale(13)),
              ),
            ),
          ),
      ],
    );
  }

  static Widget _buildContacts(double Function(double) scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Our Contacts",
          style: TextStyle(
            fontSize: scale(16),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: scale(10)),
        Text(
          "Address: 27 Division St, Berakuti, NY 121102, USA",
          style: TextStyle(color: Colors.white70, fontSize: scale(13)),
        ),
        SizedBox(height: scale(6)),
        Text("Phone: +8 1440 456 782",
            style: TextStyle(color: Colors.white70, fontSize: scale(13))),
        Text("Fax: +8 846512 456 788",
            style: TextStyle(color: Colors.white70, fontSize: scale(13))),
      ],
    );
  }

  static Widget _buildRecentPosts(double Function(double) scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Recent Posts",
          style: TextStyle(
            fontSize: scale(16),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: scale(10)),
        _recentPost("Get Around Easily York Service", "23 Jun 2023", scale),
        _recentPost("Best Digital Solutions Ideas", "23 Jun 2023", scale),
      ],
    );
  }

  static Widget _recentPost(String title, String date, double Function(double) scale) {
    return Padding(
      padding: EdgeInsets.only(bottom: scale(10)),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[800],
              radius: scale(20),
              child: Icon(Icons.article, color: Colors.white, size: scale(16)),
            ),
            SizedBox(width: scale(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(date, style: TextStyle(color: Colors.orange, fontSize: scale(12))),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: scale(13),
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _hoverIcon(IconData icon, String tooltip, double Function(double) scale) {
    ValueNotifier<bool> hovered = ValueNotifier(false);
    return MouseRegion(
      onEnter: (_) => hovered.value = true,
      onExit: (_) => hovered.value = false,
      cursor: SystemMouseCursors.click,
      child: ValueListenableBuilder<bool>(
        valueListenable: hovered,
        builder: (context, isHovered, _) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: EdgeInsets.symmetric(horizontal: scale(5)),
          width: scale(40),
          height: scale(40),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isHovered ? Colors.orange : Colors.grey[800],
          ),
          child: Tooltip(
            message: tooltip,
            child: Icon(icon, color: Colors.white, size: scale(20)),
          ),
        ),
      ),
    );
  }
}
