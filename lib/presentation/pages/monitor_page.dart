import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../presentation/cubits/sensor_cubit.dart';

class Monitor extends StatelessWidget {
  const Monitor({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorCubit, SensorState>(
      builder: (context, state) {
        if (state is SensorLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SensorError) {
          return Center(child: Text('Error: ${state.message}'));
        }

        if (state is SensorLoaded) {
          return Column(
            children: [
              CustomGauge(
                "Gas",
                (double.parse(state.analogValues[0])) / 100,
                '%',
                state.analogValues,
              ),
              CustomGauge(
                "Tempereture",
                (((double.parse(state.analogValues[1])) + 40) / 120),
                '°C',
                state.analogValues,
              ),
              CustomGauge(
                "Humidity",
                (double.parse(state.analogValues[2])) / 100,
                '%',
                state.analogValues,
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}

/// Custom gauge widget - preserves exact original styling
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
