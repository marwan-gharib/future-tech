import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../cubits/device_cubit.dart';
import '../cubits/device_state.dart';
import '../widgets/device_card.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state is DeviceLoading || state is DeviceInitial) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is DeviceError) {
          return Center(child: Text("Error: ${state.message}", style: const TextStyle(color: Colors.white)));
        } else if (state is DeviceLoaded) {
          return ListView.builder(
            itemCount: state.devices.length,
            itemBuilder: (context, index) {
              final device = state.devices[index];
              final cardData = _myCards[index];

              return DeviceCard(
                leading: cardData.icon,
                title: cardData.title,
                status: device.status,
                onToggle: (val) {
                  context.read<DeviceCubit>().toggleDevice(index, val);
                },
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class CardData {
  final Icon icon;
  final String title;

  CardData({required this.icon, required this.title});
}

final List<CardData> _myCards = [
  CardData(
      icon: const Icon(Icons.lightbulb_outline, color: Colors.white),
      title: "Home Light"),
  CardData(
      icon: const Icon(Icons.light, color: Colors.white),
      title: "Garage Light"),
  CardData(
      icon: const Icon(Icons.door_sliding_outlined, color: Colors.white),
      title: "Home Door"),
  CardData(
      icon: const Icon(Icons.garage_outlined, color: Colors.white),
      title: "Garage Door"),
  CardData(
      icon: const Icon(Icons.wind_power_outlined, color: Colors.white),
      title: "Fan"),
  CardData(
      icon: const Icon(FontAwesomeIcons.fan, color: Colors.white),
      title: "Hood"),
  CardData(
      icon: const Icon(Icons.sensor_window_outlined, color: Colors.white),
      title: "Window 1"),
  CardData(
      icon: const Icon(Icons.sensor_window_outlined, color: Colors.white),
      title: "Window 2"),
  CardData(
      icon: const Icon(Icons.power, color: Colors.white), title: "Plugin 1"),
  CardData(
      icon: const Icon(Icons.power, color: Colors.white), title: "Plugin 2"),
];
