<p align="center">
  <img src="assets/app_logo.png" alt="Future Tech Logo" width="180" />
</p>

<h1 align="center">Future Tech Smart Home</h1>

<p align="center">
  <strong>Next-Generation IoT Home Automation & Real-Time Monitoring</strong>
</p>

<br>

## 🚀 Overview

Future Tech is an enterprise-grade IoT smart home ecosystem that seamlessly bridges mobile control with physical hardware. Designed for low-latency execution and high reliability, it provides an intuitive interface for managing home appliances, monitoring environmental metrics in real-time, and executing voice-activated commands. 

Powered by Flutter and the Firebase Realtime Database, Future Tech eliminates network polling, establishing a persistent, bidirectional synchronization layer between your mobile device and your smart home hardware.

## ✨ Key Features

- **Instant Hardware Actuation** 
  Trigger lighting, fans, garage doors, and windows with absolute zero perceived latency.
- **Live Telemetry & Sensor Monitoring** 
  Stream real-time environmental metrics—including ambient temperature, relative humidity, and MQ9 gas levels—visualized through dynamic, high-fidelity gauges.
- **Bilingual Voice Processing** 
  Execute natural language voice commands via hardware microphones, featuring integrated parsing models for both English and Arabic (e.g., *"Open light of room"* or *"افتح نور الغرفه"*).
- **Reactive State Sync** 
  If a physical hardware switch is toggled locally in the home, the mobile application UI instantly reflects the updated physical state globally.

## 🛠 Tech Stack

- **Client Application:** Flutter (Dart)
- **Real-Time Backend:** Firebase Realtime Database
- **State Management:** `flutter_bloc` (Cubit architecture), Stream Builder
- **Hardware Integrations:** `permission_handler`, native `speech_to_text` engine

## ⚙️ How It Works

Future Tech relies on a bidirectional data pipeline that connects the mobile frontend directly to IoT microcontrollers (e.g., ESP32/NodeMCU) via Firebase.

1. **State Mutation:** When a user initiates a command (via UI toggle or voice input), the application writes a boolean state flag directly to a centralized node in the Firebase Realtime Database.
2. **Hardware Execution:** Connected IoT devices subscribe to these Firebase nodes. Upon receiving a state change event, the hardware immediately actuates the physical relay (e.g., turning on a light).
3. **Telemetry Streaming:** Conversely, sensors constantly stream their data back to dedicated Firebase nodes. The mobile application listens to these nodes using asynchronous streams, driving smooth gauge animations the millisecond environmental data shifts.

## 📱 Use Cases

- **Remote Property Management:** Control and secure entryways (doors, garage) from anywhere in the world.
- **Environmental Safety:** Proactively monitor MQ9 gas levels and ambient temperatures to prevent home hazards.
- **Accessibility:** Hands-free smart home management using robust voice commands, maximizing convenience and mobility.

---

### License

Released under the [MIT License](LICENSE).
