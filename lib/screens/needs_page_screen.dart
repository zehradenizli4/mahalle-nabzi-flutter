import 'package:flutter/material.dart';

class NeedsPageScreen extends StatelessWidget {
  const NeedsPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
   
    final List<Map<String, dynamic>> needs = [
      {
        'title': 'Öğrenciye Kitap Desteği',
        'desc': 'Üniversite sınavına hazırlanan bir kardeşimiz için AYT-TYT sayısal hazırlık kitaplarına ihtiyaç vardır.',
        'raised': 3, 
        'total': 5,  
        'urgency': 'Yüksek'
      },
      {
        'title': 'Sokak Hayvanları İçin Mama',
        'desc': 'Mahallemizdeki besleme noktaları için kuru kedi ve köpek maması desteği aranıyor.',
        'raised': 15,
        'total': 20,
        'urgency': 'Normal'
      },
      {
        'title': 'İlkokul Öğrencisine Kırtasiye',
        'desc': 'Yeni dönem için defter, çanta ve boya kalemi seti ihtiyacı bulunmaktadır.',
        'raised': 1,
        'total': 1,
        'urgency': 'Tamamlandı'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yardımlaşma & İhtiyaçlar', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: needs.length,
        itemBuilder: (context, index) {
      
          double progress = needs[index]['raised'] / needs[index]['total'];
          bool isCompleted = needs[index]['urgency'] == 'Tamamlandı';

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
                      Expanded(
                        child: Text(
                          needs[index]['title']!,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isCompleted 
                              ? Colors.green.withOpacity(0.2) 
                              : (needs[index]['urgency'] == 'Yüksek' ? Colors.red.withOpacity(0.2) : Colors.orange.withOpacity(0.2)),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          needs[index]['urgency']!,
                          style: TextStyle(
                            color: isCompleted ? Colors.green : (needs[index]['urgency'] == 'Yüksek' ? Colors.red : Colors.orange),
                            fontWeight: FontWeight.bold, 
                            fontSize: 12
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  Text(
                    needs[index]['desc']!,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Destek: ${needs[index]['raised']} / ${needs[index]['total']}',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                      Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(isCompleted ? Colors.green : Theme.of(context).primaryColor),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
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