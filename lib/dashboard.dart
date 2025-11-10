import 'package:flutter/material.dart';
import 'profile.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  const DashboardPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "NovelNesia",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Selamat Datang, $username!",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('images/banner.png'),
            ),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _menuItem(context, Icons.person, "Profil", const ProfilePage()),
                _menuItem(context, Icons.menu_book, "Koleksi", null),
                _menuItem(context, Icons.settings, "Pengaturan", null),
              ],
            ),
            const SizedBox(height: 20),

            // Bagian Buku Terbaru
            const Text(
              "Terbaru",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Mari mulai perjalanan membaca Anda bersama NovelNesia dan temukan cerita yang menginspirasi setiap langkah hidup Anda!",
            ),
            const SizedBox(height: 16),

            // List Buku
            SizedBox(
              height: 260,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _bookCard(
                    image: 'images/laskar_pelangi.jpg',
                    title: "Laskar Pelangi",
                    author: "Andrea Hirata",
                    publisher: "Bentang Pustaka",
                    price: "Rp 90.000",
                    context: context,
                  ),
                  _bookCard(
                    image: 'images/laut_bercerita.jpg',
                    title: "Laut Bercerita",
                    author: "Leila S. Chudori",
                    publisher: "Gramedia",
                    price: "Rp 80.000",
                    context: context,
                  ),
                  _bookCard(
                    image: 'images/negeri_5_menara.jpg',
                    title: "Negeri 5 Menara",
                    author: "Ahmad Fuadi",
                    publisher: "Gramedia",
                    price: "Rp 85.000",
                    context: context,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String label,
    Widget? page,
  ) {
    return GestureDetector(
      onTap: page != null
          ? () =>
                Navigator.push(context, MaterialPageRoute(builder: (_) => page))
          : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.indigo.shade100,
            child: Icon(icon, color: Colors.indigo),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // Widget Card Buku
  Widget _bookCard({
    required BuildContext context,
    required String image,
    required String title,
    required String author,
    required String publisher,
    required String price,
  }) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  image,
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text("Penulis: $author", style: const TextStyle(fontSize: 12)),
              Text(
                "Penerbit: $publisher",
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Membeli $title...")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Beli",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
