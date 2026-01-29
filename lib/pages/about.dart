import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // FOTO / BANNER
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: const DecorationImage(
                    image: AssetImage('assets/rr.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // JUDUL (LEBIH BESAR & TENGAH)
              const Text(
                'Tentang Kebabkaran',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 20),

              // DESKRIPSI (RAPI, SATU BLOK, TENGAH)
              const Text(
                'Kebab Hitam Kebabkaran merupakan perpaduan antara inovasi dan cita rasa autentik. '
                'Menggunakan kulit kebab berwarna hitam dari bahan alami pilihan, kami menghadirkan '
                'sajian eksklusif dengan isian daging berkualitas tinggi, sayuran segar, serta saus racikan khusus,'
                'Setiap gigitan mencerminkan komitmen kami terhadap kualitas, keunikan, dan '
                'pengalaman kuliner yang dapat dinikmati oleh semua kalangan, '
                'menjadikan Kebabkaran sebagai pilihan tepat bagi pecinta kebab premium.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
