// class NotificationManageSettings {
//   final bool allPushNotifications;
//   final bool challengeAlert;
//   final bool rewardAlert;
//   final bool deviceUpdates;
//
//   NotificationManageSettings({
//     required this.allPushNotifications,
//     required this.challengeAlert,
//     required this.rewardAlert,
//     required this.deviceUpdates,
//   });
//
//   /// Factory constructor from Map
//   factory NotificationManageSettings.fromMap(Map<String, bool> map) {
//     return NotificationManageSettings(
//       allPushNotifications: map['allPushNotifications'] ?? false,
//       challengeAlert: map['challengeAlert'] ?? false,
//       rewardAlert: map['rewardAlert'] ?? false,
//       deviceUpdates: map['deviceUpdates'] ?? false,
//     );
//   }
//
//   /// Convert to Map
//   Map<String, bool> toMap() {
//     return {
//       'allPushNotifications': allPushNotifications,
//       'challengeAlert': challengeAlert,
//       'rewardAlert': rewardAlert,
//       'deviceUpdates': deviceUpdates,
//     };
//   }
//
//   /// Copy with new values
//   NotificationManageSettings copyWith({
//     bool? allPushNotifications,
//     bool? challengeAlert,
//     bool? rewardAlert,
//     bool? deviceUpdates,
//   }) {
//     return NotificationManageSettings(
//       allPushNotifications:
//       allPushNotifications ?? this.allPushNotifications,
//       challengeAlert: challengeAlert ?? this.challengeAlert,
//       rewardAlert: rewardAlert ?? this.rewardAlert,
//       deviceUpdates: deviceUpdates ?? this.deviceUpdates,
//     );
//   }
//
//   @override
//   String toString() {
//     return 'NotificationManageSettings(all: $allPushNotifications, challenge: $challengeAlert, reward: $rewardAlert, updates: $deviceUpdates)';
//   }
// }
