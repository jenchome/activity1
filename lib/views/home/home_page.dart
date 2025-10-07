import 'package:flutter/material.dart';

import '../../models/wedding_service.dart';
import '../vendors/vendors_page.dart';
import '../contact/contact_page.dart';
import '../examples/hello_stateless.dart';
import '../examples/hello_stateful.dart';
import '../examples/adaptive_screen.dart';
import '../examples/staggered_gallery.dart';
import 'widgets/home_services_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<String> _vendors = const [
    '🌸 Blossom Florist',
    '📸 Moments Photography',
    '🍽️ Taste Catering',
    '🎵 Sound & Vibes',
    '👗 Dream Dresses',
    '💄 Glow Makeup',
  ];

  final List<WeddingService> _services = const [
    WeddingService(
      title: 'Photography/Videography',
      description:
          'Professional photographers or videographers who capture engagement sessions, ceremony moments, and reception highlights. Services include edited photo albums, cinematic highlight reels, or drone footage for outdoor weddings.',
      icon: '📸',
      color: Colors.blue,
    ),
    WeddingService(
      title: 'Catering',
      description:
          'Food and beverage providers offering customized menus, from multi-course dinners to dessert bars or food trucks. They handle dietary needs (e.g., vegan, gluten-free) and may provide bar services or signature cocktails.',
      icon: '🍴',
      color: Colors.orange,
    ),
    WeddingService(
      title: 'Floral Design',
      description:
          'Florists who create bouquets, centerpieces, ceremony arches, and other floral decor tailored to the wedding\'s theme or color scheme. Services may include delivery, setup, and eco-friendly options.',
      icon: '🌸',
      color: Colors.green,
    ),
    WeddingService(
      title: 'Music/Entertainment',
      description:
          'DJs, live bands, or solo musicians providing ceremony music, cocktail hour ambiance, or dance floor hits. Some offer extras like photo booths, lighting, or emcee services.',
      icon: '🎶',
      color: Colors.purple,
    ),
    WeddingService(
      title: 'Venue Rental',
      description:
          'Locations like barns, hotels, gardens, or beachfront properties for ceremonies and receptions. Services include space rental, on-site coordination, and amenities like parking or AV equipment.',
      icon: '🏛️',
      color: Colors.brown,
    ),
    WeddingService(
      title: 'Wedding Planning/Coordination',
      description:
          'Full-service planners or day-of coordinators who manage timelines, vendors, and logistics. They offer packages from budget planning to complete event design and execution.',
      icon: '📋',
      color: Colors.teal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      HomeServicesPage(services: _services),
      VendorsPage(vendors: _vendors),
      const ContactPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('💍 Wedding Organizer'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: <Color>[Colors.pink, Colors.purpleAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[Colors.pink, Colors.purpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Center(
                child: Text(
                  'Wedding Menu 💕',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.pink),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.store, color: Colors.pink),
              title: const Text('Vendors'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_phone, color: Colors.pink),
              title: const Text('Contact'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 2);
              },
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Text('Examples', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.pink)),
            ),
            ListTile(
              leading: const Icon(Icons.text_fields, color: Colors.pink),
              title: const Text('Hello (Stateless)'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelloStateless()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.countertops, color: Colors.pink),
              title: const Text('Hello (Stateful + Counter)'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HelloStateful()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone_iphone, color: Colors.pink),
              title: const Text('Adaptive (Material/Cupertino)'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdaptiveScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.grid_view, color: Colors.pink),
              title: const Text('Staggered Gallery'),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const StaggeredGallery()));
              },
            ),
          ],
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int i) => setState(() => _currentIndex = i),
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Vendors'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_phone), label: 'Contact'),
        ],
      ),
    );
  }
}


