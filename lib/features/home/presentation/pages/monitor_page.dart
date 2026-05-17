import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../presentation/cubits/sensor_cubit.dart';
import '../widgets/custom_gauge.dart';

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
