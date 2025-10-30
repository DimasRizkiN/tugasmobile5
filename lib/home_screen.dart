import 'package:flutter/material.dart';
import 'package:tugaspertemuan5/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk
final List<Map<String, dynamic>> products = [
  {
    "title": "Smartphone Samsung Galaxy S24",
    "image": "assets/images/samsungs24.jpeg",
    "description": 
        "Samsung Galaxy S24 merupakan smartphone flagship terbaru yang dibekali layar Dynamic AMOLED 2X berukuran 6.2 inci dengan refresh rate 120Hz. "
        "Ditenagai prosesor Exynos 2400, ponsel ini menghadirkan performa cepat dan efisien untuk multitasking maupun gaming. "
        "Dilengkapi sistem tiga kamera belakang 50MP, 12MP ultrawide, dan 10MP telephoto dengan zoom optik 3x. "
        "Baterai 4000 mAh mendukung pengisian cepat 25W, serta fitur AI terbaru untuk optimalisasi foto dan produktivitas."
  },
  {
    "title": "Smartphone iPhone 15 Pro",
    "image": "assets/images/iphone15.jpeg",
    "description": 
        "iPhone 15 Pro hadir dengan bodi titanium yang kokoh namun ringan, serta chip A17 Pro yang dirancang khusus untuk performa tinggi dan efisiensi daya. "
        "Mengusung layar Super Retina XDR 6.1 inci dengan ProMotion 120Hz untuk tampilan yang lebih halus. "
        "Kamera utama 48MP mampu menghasilkan foto detail dan video 4K ProRes yang menakjubkan. "
        "Dengan port USB-C, Dynamic Island, dan sistem operasi iOS 17, perangkat ini menghadirkan pengalaman premium khas Apple."
  },
  {
    "title": "Laptop ASUS ROG Zephyrus G14",
    "image": "assets/images/asusrogg14.jpeg",
    "description": 
        "ASUS ROG Zephyrus G14 adalah laptop gaming ringkas dengan performa luar biasa. "
        "Ditenagai prosesor AMD Ryzen 9 dan GPU NVIDIA GeForce RTX 4070, laptop ini mampu menjalankan game AAA dengan lancar. "
        "Layar QHD+ 165Hz memberikan visual tajam dan respons cepat, ideal untuk gamer dan kreator konten. "
        "Desain AniMe Matrix di cover memberikan sentuhan personalisasi unik, sementara baterainya tahan lama hingga 10 jam penggunaan normal."
  },
  {
    "title": "Television LG OLED C3",
    "image": "assets/images/tvgoled.jpeg",
    "description": 
        "LG OLED C3 adalah TV premium dengan panel OLED evo 4K yang menghasilkan warna akurat dan hitam pekat sempurna. "
        "Dilengkapi prosesor α9 Gen6 AI untuk peningkatan gambar dan suara otomatis sesuai konten yang ditampilkan. "
        "Mendukung Dolby Vision dan Dolby Atmos untuk pengalaman menonton seperti di bioskop. "
        "Dengan WebOS terbaru, kamu bisa mengakses Netflix, YouTube, dan Disney+ dengan mudah, serta fitur Game Optimizer untuk gaming yang halus."
  },
  {
    "title": "Laptop MacBook Air M3",
    "image": "assets/images/macbook.jpeg",
    "description": 
        "MacBook Air M3 menggabungkan desain tipis dan ringan dengan kekuatan chip Apple M3 generasi terbaru. "
        "Dengan layar Liquid Retina 13.6 inci, laptop ini menampilkan warna yang hidup dan detail tajam. "
        "Performa CPU dan GPU meningkat signifikan dibanding generasi sebelumnya, ideal untuk pekerjaan kreatif maupun tugas harian. "
        "Baterai tahan hingga 18 jam, keyboard Magic Keyboard yang nyaman, serta sistem operasi macOS Sonoma membuat pengalaman komputasi semakin menyenangkan."
  },
  {
    "title": "Smartphone Xiaomi 14 Ultra",
    "image": "assets/images/xiomi14ultra.jpeg",
    "description": 
        "Xiaomi 14 Ultra menghadirkan kolaborasi fotografi profesional bersama Leica. "
        "Dibekali sensor utama 1 inci 50MP Leica Summilux, hasil foto tajam di berbagai kondisi cahaya. "
        "Menggunakan chipset Snapdragon 8 Gen 3 dengan RAM LPDDR5X dan penyimpanan UFS 4.0 untuk performa ekstrem. "
        "Layar AMOLED 6.73 inci 120Hz dengan resolusi QHD+ memberikan tampilan yang jernih dan imersif. "
        "Baterai 5000mAh mendukung pengisian cepat 90W kabel dan 50W nirkabel."
  },
];


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(products[index]["title"]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: products[index]["title"],
                      productImage: products[index]["image"],
                      productDescription: products[index]["description"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
