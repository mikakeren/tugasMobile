import 'package:flutter/material.dart';

class ReviewPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // HEADER (BUKAN APPBAR)
          Text(
            'Review Pelanggan',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 1,
            ),
          ),

          SizedBox(height: 16),

          _ReviewCard(
            name: 'Raphaee',
            review: 'Kebabnya Hitam unik, Jadi ingat sesuatu:)',
          ),
          _ReviewCard(
            name: 'Bahlil Stecu',
            review: 'Ada rasa pahit nya dikit, overall saya tetap suka.',
          ),
          _ReviewCard(
            name: 'Ecep Juna',
            review: 'Pedasnya pas, bikin nagih.',
          ),
          _ReviewCard(
            name: 'Ehan Wangsaft',
            review: 'Pelayanannya cepat dan ramah.',
          ),
          _ReviewCard(
            name: 'Abay Offlaner Sejati',
            review: 'Favorit kalau lagi lapar malam-malam.',
          ),
          _ReviewCard(
            name: 'DenSJW',
            review: 'Favoritnya menemanin leveling loh yaa malam-malam',
          ),
          _ReviewCard(
            name: 'rusdi cilacap',
            review: 'Setelah Makan ini Makin Semangat Buat kerja lagi',
          ),
          _ReviewCard(
            name: 'Odeng Roblox',
            review: 'di rekomendasikan sama teman eh malah ketagihan cik',
          ),
          _ReviewCard(
            name: 'fufuhaha',
            review: 'Setelah Memakan kebabkaran Aku jadi semangat lagi nyari topik di internet',
          ),
          _ReviewCard(
            name: 'Deno Chindo Hunter',
            review: 'Habis Makan Dari menu ini aku Langsung dapat cewe chindo (chindo Citra Land)',
          ),
          _ReviewCard(
            name: 'Kaireng',
            review: 'Setelah makan kebakaran  aku langsung semangat buat push rank sama teman-teman',
          ),
          _ReviewCard(
            name: 'IbasCOKI',
            review: 'Setelah makan kebakaran  aku makin itam dari sekarang',
            ),
        ],
      ),
    );
  }
}

/* =========================================================
   REVIEW CARD
   ========================================================= */

class _ReviewCard extends StatelessWidget {
  final String name;
  final String review;

  const _ReviewCard({
    required this.name,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.red,
          child: Icon(
            Icons.person,
            color: Colors.white,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          review,
          style: const TextStyle(
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}
