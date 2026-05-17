class FirebasePaths {
  // Device status paths
  static const String homeLedStatus = 'home_led/status';
  static const String garageLedStatus = 'garage_led/status';
  static const String homeDoorStatus = 'home_door/status';
  static const String garageDoorStatus = 'garage_door/status';
  static const String fanStatus = 'fan/status';
  static const String hoodStatus = 'hood/status';
  static const String windowOneStatus = 'window_one/status';
  static const String windowTwoStatus = 'window_two/status';
  static const String plugInOneStatus = 'plug_in_one/status';
  static const String plugInTwoStatus = 'plug_in_two/status';

  // Sensor value paths
  static const String gasValue = 'mq9/value';
  static const String tempValue = 'temp/value';
  static const String humidityValue = 'humidity/value';

  static const List<String> devicePaths = [
    homeLedStatus,
    garageLedStatus,
    homeDoorStatus,
    garageDoorStatus,
    fanStatus,
    hoodStatus,
    windowOneStatus,
    windowTwoStatus,
    plugInOneStatus,
    plugInTwoStatus,
  ];

  static const List<String> sensorPaths = [gasValue, tempValue, humidityValue];
}
