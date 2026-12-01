
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'auth_service.dart';
import 'orders_service.dart';
import 'notification_service.dart';

/// EmailJS configuration.
class EmailConfig {
  static const String serviceId = 'service_v32p9pn';
  static const String templateId = 'template_5rp083m';
  static const String publicKey = 'ewQ6BNZlqkQwEE0UU';
}

class EmailService {
  static const String _endpoint =
      'https://api.emailjs.com/api/v1.0/email/send';

  /// Sends an order confirmation email to the logged-in user.
  static Future<bool> sendOrderConfirmation({
    required Order order,
    required AppUser user,
  }) async {
    final itemsText = order.items.map((item) {
      return '${item.quantity} x ${item.food.name} '
          '(R ${item.total.toStringAsFixed(2)})';
    }).join('\n');

    final templateParams = {
      'to_email': user.email,
      'to_name': '${user.firstName} ${user.lastName}',
      'order_number': order.id,
      'order_time': formatDateTime(order.date),
      'order_items': itemsText,
      'order_total': 'R ${order.total.toStringAsFixed(2)}',
      'payment_method': order.paymentMethod,
      'delivery_address': order.address,
      'customer_phone': order.phone,
      'order_notes': order.notes.isEmpty ? 'None' : order.notes,
    };

    try {
      debugPrint('Sending order confirmation email...');
      debugPrint('Recipient: ${user.email}');

      final response = await http.post(
        Uri.parse(_endpoint),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'service_id': EmailConfig.serviceId,
          'template_id': EmailConfig.templateId,
          'user_id': EmailConfig.publicKey,
          'template_params': templateParams,
        }),
      );

      debugPrint('EmailJS status: ${response.statusCode}');
      debugPrint('EmailJS response: ${response.body}');

      if (response.statusCode == 200) {
        debugPrint('Order confirmation email request successful.');
        return true;
      }

      debugPrint('EmailJS failed to send the request.');
      return false;
    } catch (e) {
      debugPrint('EmailJS request failed: $e');
      return false;
    }
  }
}
