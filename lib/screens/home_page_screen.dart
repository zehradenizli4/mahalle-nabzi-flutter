import 'package:flutter/material.dart';

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    final List<Map<String, String>> announcements = [
      {
        'title': 'Mahalle Meclisi Toplantısı',
        'desc': 'Bu pazar saat 14:00\'te mahalle parkında çevre düzenlemesi ve güvenlik konularını konuşmak üzere toplanıyoruz. Tüm sakinlerimiz davetlidir.',
        'time': '2 saat önce',
        'category': 'Etkinlik'
      },
      {
        'title': 'Kayıp Kedi İlanı (Pamuk)',
        'desc': 'Atatürk Caddesi civarında 2 yaşındaki beyaz renkli, tasmalı kedimiz Pamuk kaybolmuştur. Görenlerin insaniyet namına haber vermesi rica olunur.',
        'time': '5 saat önce',
        'category': 'Kayıp İlanı'
      },
      {
        'title': 'Kan Bağışı Kampanyası',
        'desc': 'Kızılay kan bağışı aracı yarın sabah 09:00 - 18:00 saatleri arasında mahalle muhtarlığı önünde olacaktır. Desteklerinizi bekliyoruz.',
        'time': '1 gün önce',
        'category': 'Duyuru'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mahalle Akışı', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          announcements[index]['category']!,
                          style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                      Text(announcements[index]['time']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Başlık
                  Text(
                    announcements[index]['title']!,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Açıklama
                  Text(
                    announcements[index]['desc']!,
                    style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.3),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}