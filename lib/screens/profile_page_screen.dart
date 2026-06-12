import 'package:flutter/material.dart';

class ProfilePageScreen extends StatelessWidget {
  const ProfilePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profilim', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFFFD700), // Gold tema rengimiz
                child: Icon(Icons.person, size: 60, color: Colors.black),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Amine Zehra Denizli',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Samsun Üniversitesi Sakini',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.email_outlined),
                      title: Text('E-posta'),
                      subtitle: Text('zehra@samsun.edu.tr'),
                    ),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.location_city_outlined),
                      title: Text('Mahalle'),
                      subtitle: Text('Üniversite Mahallesi'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Dayanışma Rozetlerim',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildBadge(context, Icons.menu_book, 'Kitap Dostu'),
                        _buildBadge(context, Icons.pets, 'Hayvansever'),
                        _buildBadge(context, Icons.volunteer_activism, 'Gönüllü'),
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

  Widget _buildBadge(BuildContext context, IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          child: Icon(icon, color: Theme.of(context).primaryColor),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}