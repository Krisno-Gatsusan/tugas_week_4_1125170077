import 'package:flutter/material.dart';

void main() {
  runApp(const KRPROJECT());
}

class KRPROJECT extends StatelessWidget {
  const KRPROJECT({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KR PROJECT',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    Center(
      child: Text(
        'Hi, KRISNO GATSUSAN!',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
    ),
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nama : Krisno Gatsusan Wijaya Kusuma',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Text(
            'NIM    : 1125170077',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Text(
            'Prodi  : Teknik Informatika',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ],
      ),
    ),
    Center(
      child: Text(
        'Halaman Setting',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
      ),
    ),
  ];

  void navigateToPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KR PROJECT'),
        backgroundColor: Colors.blueAccent,
      ),

      // Drawer
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('../assets/kris.jpeg'),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Krisno Gatsusan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '1125170077',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    'gatsusank@gmail.com',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                navigateToPage(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profile'),
              onTap: () {
                navigateToPage(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                navigateToPage(2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Kamu telah logout')),
                );
              },
            ),
          ],
        ),
      ),

      //  homepage
      body: _pages[_selectedIndex],
    );
  }
}
