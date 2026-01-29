import 'package:flutter/material.dart';
import 'menu.dart';
import 'about.dart';
import 'review.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeWelcome(), // Halaman welcome dengan background
    MenuPage(),
    AboutPage(),
    ReviewPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        title: const Text(
          'Kebabkaran',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
      ),

      // Body
      body: _pages[_currentIndex],

      // BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.black54,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fastfood),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rate_review),
            label: 'Review',
          ),
        ],
      ),
    );
  }
}

/// WIDGET HOME WELCOME DENGAN BACKGROUND & TULISAN CENTER
class HomeWelcome extends StatelessWidget {
  const HomeWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // BACKGROUND IMAGE
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/dd.jpg'), // Ganti dengan asset kamu
              fit: BoxFit.cover,
            ),
          ),
        ),

        // OVERLAY GELAP AGAR TEKS TERLIHAT JELAS
        Container(
          color: Colors.black.withOpacity(0.45),
        ),

        // TEKS DI TENGAH
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text.rich(
              TextSpan(
                children: [
                  // Outline putih "Selamat Datang"
                  TextSpan(
                    text: 'Selamat Datang\n',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      foreground: Paint()
                        ..color = Colors.white,
                    ),
                  ),

                  // Subjudul
                  const TextSpan(
                    text: 'di Kebabkaran\n',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),

                  // Tagline
                  const TextSpan(
                    text: 'Pedasnya Bikin Nagih 🔥',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
