import 'package:flutter/foundation.dart';

/// Formats a date like "30 Nov 2026, 12:31". Also handy for emails.
String formatDateTime(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.day)} ${months[d.month - 1]} ${d.year}, '
      '${two(d.hour)}:${two(d.minute)}';
}

class AppNotification {
  final String title;
  final String message;
  final DateTime time;
  bool read;

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    this.read = false,
  });
}

/// App-wide list of notifications (in memory only for now).
class NotificationsService {
  NotificationsService._();
  static final NotificationsService instance = NotificationsService._();

  final ValueNotifier<List<AppNotification>> items =
      ValueNotifier<List<AppNotification>>([]);

  int get unreadCount => items.value.where((n) => !n.read).length;

  void add({required String title, required String message}) {
    final n = AppNotification(
      title: title,
      message: message,
      time: DateTime.now(),
    );
    // newest first
    items.value = [n, ...items.value];
  }

  void markRead(AppNotification n) {
    n.read = true;
    items.value = List<AppNotification>.from(items.value);
  }

  void markAllRead() {
    for (final n in items.value) {
      n.read = true;
    }
    items.value = List<AppNotification>.from(items.value);
  }

  void remove(AppNotification n) {
    items.value = items.value.where((x) => x != n).toList();
  }

  void clear() => items.value = [];
}