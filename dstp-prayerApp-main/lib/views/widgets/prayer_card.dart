import 'package:flutter/material.dart';

class PrayerCard extends StatelessWidget {
  final String name;
  final String time;

  final double s;

  const PrayerCard({super.key, required this.name, required this.time, required this.s});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52 * s,
      padding: EdgeInsets.symmetric(horizontal: 26 * s),
      decoration: BoxDecoration(color: const Color(0xFF30275A), borderRadius: BorderRadius.circular(14 * s)),
      child: Row(
        children: [
          Icon(Icons.timer_outlined, color: Colors.white, size: 22 * s),
          SizedBox(width: 1 * s),
          Text(
            name,
            style: TextStyle(color: Colors.white, fontSize: 20 * s, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          Text(
            time,
            style: TextStyle(color: Colors.white, fontSize: 18 * s, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
