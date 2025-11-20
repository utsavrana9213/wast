// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
//
//
// final _observers = <State, _LifecycleLogger>{};
//
// void addAppLifecycleObserver(State state) {
//   if (_observers.containsKey(state)) return;
//   final observer = _LifecycleLogger(state);
//   _observers[state] = observer;
//   WidgetsBinding.instance.addObserver(observer);
//   print("🌱 App lifecycle observer added");
// }
//
// void removeAppLifecycleObserver(State state) {
//   final observer = _observers.remove(state);
//   if (observer != null) {
//     WidgetsBinding.instance.removeObserver(observer);
//     print("🧹 App lifecycle observer removed");
//   }
// }
//
// // ✅ Import your location function
//
// class _LifecycleLogger with WidgetsBindingObserver {
//   final State state;
//
//   _LifecycleLogger(this.state);
//
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     switch (state) {
//       case AppLifecycleState.resumed:
//         // print("✅ App is in FOREGROUND (resumed)");
//         getUserLocation().then((pos){
//           if (pos != null) {
//             print("📍 "
//                 "FOREGROUND Latitude:======> ${pos.latitude},"
//                 "FOREGROUND Longitude:=======> ${pos.longitude}");
//           } else {
//             print("⚠️ Failed to get location.==========>");
//           }
//         });
//         break;
//       case AppLifecycleState.inactive:
//         print("⏸️ App is INACTIVE (e.g., phone call or overlay)");
//         break;
//       case AppLifecycleState.paused:
//         getUserLocation().then((pos){
//           if (pos != null) {
//             print("📍 "
//                 "BACKGROUND Latitude:======> ${pos.latitude},"
//                 "BACKGROUND Longitude:=======> ${pos.longitude}");
//           } else {
//             print("⚠️ Failed to get location.==========>");
//           }
//         });
//         print("🏃 App is in BACKGROUND (paused)");
//         break;
//       case AppLifecycleState.detached:
//         getUserLocation().then((pos){
//           if (pos != null) {
//             print("📍 "
//                 "Kill Latitude:======> ${pos.latitude},"
//                 "Kill Longitude:=======> ${pos.longitude}");
//           } else {
//             print("⚠️ Failed to get location.==========>");
//           }
//         });
//         print("🧯 App is DETACHED (not connected to UI)");
//         break;
//       case AppLifecycleState.hidden:
//         getUserLocation()
//             .then((pos){
//           if (pos != null) {
//             print("📍 "
//                 "HIDDEN Latitude:======> ${pos.latitude},"
//                 "HIDDEN Longitude:=======> ${pos.longitude}");
//           } else {
//             print("⚠️ Failed to get location.==========>");
//           }
//         });
//         print("🙈 App is HIDDEN (specific to some platforms)");
//         break;
//     }
//   }
// }
//
//
//
//
