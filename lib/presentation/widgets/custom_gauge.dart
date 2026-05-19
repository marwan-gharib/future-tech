import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CustomGauge extends StatelessWidget {
  final String text;
  final double percent;
  final String mark;
  final List<String> analogValues;

  const CustomGauge(
    this.text,
    this.percent,
    this.mark,
    this.analogValues, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        width: 900,
        child: Card(
          color: const Color.fromARGB(225, 0, 0, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircularPercentIndicator(
                radius: 70,
                lineWidth: 9,
                percent: percent,
                center: Text(
                  "${mark == '°C' ? (double.parse(analogValues[1])).toStringAsFixed(2) : (percent * 100).toStringAsFixed(2)}$mark",
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                progressColor: const Color.fromARGB(221, 106, 139, 53),
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
              ),
              Text(
                text,
                style: const TextStyle(
                  fontSize: 23,
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
