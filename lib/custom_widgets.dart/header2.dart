import 'package:flutter/material.dart';

class Header2Widget extends StatelessWidget {
  final String title;
  const Header2Widget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900; 

    return Container(
      height: 600,
      width: size.width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://static.vecteezy.com/system/resources/thumbnails/041/713/016/small/ai-generated-abstract-blurred-background-of-modern-office-with-glass-walls-shows-desks-and-chairs-with-computer-free-photo.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        color: Colors.black.withOpacity(0.5), 
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
          
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.computer, color: Colors.white, size: 30),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                if (!isMobile)
                  Row(
                    children: [
                      _navButton('Home', hasArrow: true),
                      _navButton('Blog', hasArrow: true),
                      _navButton('About'),
                      _navButton('Contact'),
                      const SizedBox(width: 15),
                      _searchCircle(),
                      const SizedBox(width: 15),
                      _contactButton(),
                      const SizedBox(width: 20),
                    ],
                  ),
                if (isMobile)
                  const Icon(Icons.menu, color: Colors.white),
              ],
            ),
          
      const SizedBox(height: 200), 

const Center(
  child: Text(
    "About",
    style: TextStyle(
      color: Colors.white,
      fontSize: 47,
      fontWeight: FontWeight.bold,
      height: 1.2,
      letterSpacing: 2,
    ),
  ),
),
Center(
  child: RichText(
    text: const TextSpan(
      children: [
        TextSpan(
          text: "Home / ",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w300,
       
       
          ),
        ),
        TextSpan(
          text: "About",
          style: TextStyle(
            color: Colors.amber,
            fontSize: 20,
            fontWeight: FontWeight.w300,
     
         
          ),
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


  Widget _navButton(String text, {bool hasArrow = false}) {
    return TextButton(
      onPressed: () {},
      style: ButtonStyle(
        overlayColor: MaterialStateProperty.all(Colors.transparent),
      ),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
          if (hasArrow)
            const Icon(Icons.keyboard_arrow_down,
                color: Colors.white, size: 18),
        ],
      ),
    );
  }

  
  Widget _searchCircle() {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: const Icon(Icons.search, color: Colors.white, size: 20),
    );
  }


  Widget _contactButton() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text(
            "Contact Us",
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(width: 5),
          Icon(Icons.arrow_forward, color: Colors.white, size: 18),
        ],
      ),
    );
  }
}
