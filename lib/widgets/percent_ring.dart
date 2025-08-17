import 'package:flutter/material.dart';

class PercentRing extends StatelessWidget {
  final double percent;
  final double size;
  final Color color;

  const PercentRing({
    super.key,
    required this.percent,
    this.size = 60,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: percent,
            strokeWidth: 6,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation(color),
          ),
          Text("${(percent * 100).toInt()}%"),
        ],
      ),
    );
  }
}
