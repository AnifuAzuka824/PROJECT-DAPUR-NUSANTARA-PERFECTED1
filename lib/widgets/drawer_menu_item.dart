import 'package:flutter/material.dart';

class DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const DrawerMenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color warnaTeks = const Color(0xFFB8AFA3);
    Color warnaWadah = Colors.transparent;
    Color warnaAksen = Colors.transparent;
    FontWeight beratTeks = FontWeight.w500;
    if (isActive) {
      warnaTeks = const Color(0xFFE85D3D);
      warnaWadah = const Color(0x1FE85D3D);
      warnaAksen = const Color(0xFFE85D3D);
      beratTeks = FontWeight.w700;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Material(
        color: warnaWadah,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(
                    color: warnaAksen,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 14),
                Icon(icon, size: 22, color: warnaTeks),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    color: warnaTeks,
                    fontWeight: beratTeks,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
