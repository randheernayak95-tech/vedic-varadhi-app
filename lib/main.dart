import 'package:flutter/material.dart';

void main() {
  runApp(const VedicVaradhiApp());
}

class VedicVaradhiApp extends StatelessWidget {
  const VedicVaradhiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vedic Varadhi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF8B1E1E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD97706),
          primary: const Color(0xFF8B1E1E),
          secondary: const Color(0xFFD97706),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF5),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List pujas = [
    {
      'title': 'Bahula Ekadashi Sri Venkateswara Puja',
      'date': 'Jan 3, 2027',
      'price': '₹1,116',
      'category': 'Monthly Special',
      'desc': 'Special Ekadashi sankalpam and archana for prosperity and peace.',
    },
    {
      'title': 'Masa Shivaratri Sivaradhana & Abhishekam',
      'date': 'Jan 5, 2027',
      'price': '₹1,516',
      'category': 'Abhishekam',
      'desc': 'Sacred abhishekam to Lord Shiva for health and removal of obstacles.',
    },
    {
      'title': 'Rudrabhishekam & Homam',
      'date': 'Every Monday',
      'price': '₹2,116',
      'category': 'Dosha Nivarana',
      'desc': 'Complete Sri Rudram chanting with homam for dosha nivarana.',
    },
    {
      'title': 'Dattatreya Jayanti Special Puja',
      'date': 'Upcoming',
      'price': '₹1,116',
      'category': 'Festival Special',
      'desc': 'Divine Guru anugraham and special Dattatreya homam.',
    },
  ];

  final List myBookings = [];

  void _openBookingSheet(Map puja) {
    final nameController = TextEditingController();
    final gothramController = TextEditingController();
    final nakshatramController = TextEditingController();
    final phoneController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFFFBF5),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  puja['title'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B1E1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Dakshina: ${puja['price']} • ${puja['date']}',
                  style: const TextStyle(color: Colors.black54, fontSize: 14),
                ),
                const Divider(height: 24),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Devotee Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: gothramController,
                  decoration: const InputDecoration(
                    labelText: 'Gothram',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nakshatramController,
                  decoration: const InputDecoration(
                    labelText: 'Nakshatram & Rasi',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'WhatsApp / Mobile Number',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8B1E1E),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        myBookings.add({
                          'title': puja['title'],
                          'price': puja['price'],
                          'date': puja['date'],
                          'name': nameController.text.isEmpty
                              ? 'Devotee'
                              : nameController.text,
                          'gothram': gothramController.text,
                          'phone': phoneController.text,
                        });
                        _selectedIndex = 2;
                      });
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Puja booking added to Bookings tab!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: const Text(
                      'Confirm Booking',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPujaCard(Map puja) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    puja['category'],
                    style: const TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  puja['price'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B1E1E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              puja['title'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              puja['desc'],
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  puja['date'],
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                ElevatedButton(
                  onPressed: () => _openBookingSheet(puja),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B1E1E),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Book Now'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFD97706), Color(0xFFB45309)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TODAY\'S PANCHANGAM',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.0,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Pushya Masam • Krishna Paksham',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Subha Muhurtham: 09:30 AM – 11:15 AM',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Upcoming Pujas & Sevas',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A1010),
            ),
          ),
          const SizedBox(height: 12),
          ...pujas.map((puja) => _buildPujaCard(puja)),
        ],
      ),
    );
  }

  Widget _buildPujasTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'All Pujas & Homams',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4A1010),
          ),
        ),
        const SizedBox(height: 12),
        ...pujas.map((puja) => _buildPujaCard(puja)),
      ],
    );
  }

  Widget _buildBookingsTab() {
    if (myBookings.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'No bookings yet.\nGo to Home or Pujas tab and tap "Book Now".',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: myBookings.length,
      itemBuilder: (ctx, i) {
        final b = myBookings[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green, size: 32),
            title: Text(
              b['title'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Name: ${b['name']}\nGothram: ${b['gothram']}\nDate: ${b['date']}',
            ),
            trailing: Text(
              b['price'],
              style: const TextStyle(
                color: Color(0xFF8B1E1E),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileTab() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Color(0xFF8B1E1E),
                child: Icon(Icons.temple_hindu, color: Colors.white, size: 32),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vedic Varadhi',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A1010),
                      ),
                    ),
                    Text(
                      'Vedic Varadhi Havanarchana OPC Pvt Ltd',
                      style: TextStyle(color: Colors.black54, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 32),
          const ListTile(
            leading: Icon(Icons.language, color: Color(0xFF8B1E1E)),
            title: Text('Website'),
            subtitle: Text('vedicvaradhi.com/pujas'),
          ),
          const ListTile(
            leading: Icon(Icons.support_agent, color: Color(0xFF8B1E1E)),
            title: Text('Devotee Support'),
            subtitle: Text('Available for puja sankalpam & guidance'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeTab(),
      _buildPujasTab(),
      _buildBookingsTab(),
      _buildProfileTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF8B1E1E),
        foregroundColor: Colors.white,
        title: const Text(
          'Vedic Varadhi',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF8B1E1E),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.temple_hindu), label: 'Pujas'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
