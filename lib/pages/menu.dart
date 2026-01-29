import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          // HEADER (BUKAN APPBAR)
          _MenuHeader(),

          SizedBox(height: 16),

          _MenuCard(
            title: 'Kebab Original',
            price: 'Rp 15.000',
          ),
          _MenuCard(
            title: 'Kebab Keju',
            price: 'Rp 18.000',
          ),
          _MenuCard(
            title: 'Kebab Spesial',
            price: 'Rp 22.000',
          ),
        ],
      ),
    );
  }
}

/* =========================================================
   HEADER MENU (HITAM, BUKAN MERAH)
   ========================================================= */

class _MenuHeader extends StatelessWidget {
  const _MenuHeader();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Menu Kebab',
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        letterSpacing: 1,
      ),
    );
  }
}

/* =========================================================
   MENU CARD
   ========================================================= */

class _MenuCard extends StatelessWidget {
  final String title;
  final String price;

  const _MenuCard({
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.fastfood,
          color: Colors.red,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          price,
          style: const TextStyle(
            color: Colors.black54,
          ),
        ),
        trailing: const Icon(
          Icons.local_fire_department,
          color: Colors.black,
        ),
      ),
    );
  }
}
