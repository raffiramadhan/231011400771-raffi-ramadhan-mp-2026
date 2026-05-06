import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshopList = [
    {
      "judul": "Flutter Dasar",
      "tanggal": "10 Mei 2026",
      "lokasi": "Lab Komputer A",
      "kuota": "30 Orang"
    },
    {
      "judul": "UI/UX Design",
      "tanggal": "12 Mei 2026",
      "lokasi": "Ruang Multimedia",
      "kuota": "25 Orang"
    },
    {
      "judul": "Web Development",
      "tanggal": "15 Mei 2026",
      "lokasi": "Lab Komputer B",
      "kuota": "35 Orang"
    },
    {
      "judul": "Artificial Intelligence",
      "tanggal": "19 Mei 2026",
      "lokasi": "Lab Komputer C",
      "kuota": "20 Orang"
    },
    {
      "judul": "JavaScript Dasar",
      "tanggal": "24 Mei 2026",
      "lokasi": "Lab Komputer D",
      "kuota": "40 Orang"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Kampus"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: workshopList.length,
        itemBuilder: (context, index) {
          final workshop = workshopList[index];

          return Card(
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul
                  Text(
                    workshop["judul"]!,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  // Tanggal
                  Text("Tanggal: ${workshop["tanggal"]}"),

                  // Lokasi
                  Text("Lokasi: ${workshop["lokasi"]}"),

                  // Kuota
                  Text("Kuota: ${workshop["kuota"]}"),

                  SizedBox(height: 10),

                  // Tombol
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {
                        print("Daftar ${workshop["judul"]}");
                      },
                      child: Text("Daftar"),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}