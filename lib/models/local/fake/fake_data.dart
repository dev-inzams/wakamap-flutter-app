import 'package:waka/models/local/fake/fake_notification.dart';

class FakeData {
  static List<FakeNotification> notifications = [
    FakeNotification(
      title: 'Traffic Alert 🚦',
      subtitle: 'Heavy traffic reported ahead on Main St.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Speed Camera Ahead 📸',
      subtitle: 'A speed camera is detected 500m ahead.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Road Closure 🚧',
      subtitle: 'Elm Street is closed for maintenance.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Police Reported 👮',
      subtitle: 'A police checkpoint is 1.2km ahead.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Gas Prices Updated ⛽',
      subtitle: 'New fuel prices available at Shell Station.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'New Fastest Route Found 🛣️',
      subtitle: 'Save 5 mins with an alternative route.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Severe Weather Warning ⛈️',
      subtitle: 'Heavy rain expected on your route.',
      dateTime: DateTime.now(),
    ),
    FakeNotification(
      title: 'Destination Reached 🎉',
      subtitle: 'You have arrived at your destination.',
      dateTime: DateTime.now(),
      isRead: true,
    ),
    FakeNotification(
      title: 'Trip Summary Available 📊',
      subtitle: 'Check your trip summary now.',
      dateTime: DateTime.now(),
      isRead: true,
    ),
    FakeNotification(
      title: 'New Message from Waze Chat 💬',
      subtitle: 'A user replied to your report.',
      dateTime: DateTime.now(),
      isRead: true,
    ),
  ];
}
