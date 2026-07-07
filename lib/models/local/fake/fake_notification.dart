class FakeNotification {
  final String title;
  final String subtitle;
  bool isRead;
  final DateTime dateTime;
  FakeNotification({
    this.title = '',
    this.subtitle = '',
    this.isRead = false,
    required this.dateTime,
  });
}
