import 'package:flutter/material.dart';

class GridMenuItem extends StatelessWidget {
  final String label;
  final IconData? icon;
  final String? imagePath;

  const GridMenuItem({
    super.key,
    required this.label,
    this.icon,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 200, // 🔼 Tambah tinggi biar tidak overflow
      decoration: BoxDecoration(
        color: Colors.pink[50],
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.pink.shade100, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 6,
      ), // 🔼 Tambah padding
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                imagePath!,
                height: 200, // 🔽 Sedikit dikurangi biar pas
                width: 200,
                fit: BoxFit.cover,
              ),
            )
          else
            Icon(
              icon ?? Icons.help_outline,
              size: 70,
              color: Colors.pinkAccent,
            ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
