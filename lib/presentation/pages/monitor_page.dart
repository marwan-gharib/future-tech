import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/sensor_cubit.dart';
import '../cubits/sensor_state.dart';
import '../widgets/custom_gauge.dart';

class Monitor extends StatelessWidget {
  const Monitor({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SensorCubit, SensorState>(
      builder: (context, state) {
        if (state is SensorLoading || state is SensorInitial) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SensorError) {
          return Center(child: Text("Error: ${state.message}", style: const TextStyle(color: Colors.white)));
        } else if (state is SensorLoaded) {
          return Column(
            children: state.sensors.map((sensor) {
              return _buildSensorGauge(
                sensor.name,
                sensor.value,
                sensor.unit,
                sensor.id,
              );
            }).toList(),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildSensorGauge(String title, String val, String mark, int indexForFakeArray) {
    // CustomGauge expects an array of 3 values and uses analogValues[1] for temp
    List<String> fakeArray = ['0', '0', '0'];
    fakeArray[indexForFakeArray] = val;

    double percent = 0.0;
    try {
      if (mark == '°C') {
        percent = ((double.parse(val)) + 40) / 120;
      } else {
        percent = (double.parse(val)) / 100;
      }
    } catch (e) {
      percent = 0.0;
    }

    return CustomGauge(
      title,
      percent.clamp(0.0, 1.0),
      mark,
      fakeArray,
    );
  }
}
