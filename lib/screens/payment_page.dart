
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/cart_services.dart';
import '../services/email_service.dart';
import '../services/orders_service.dart';

class _PayOption {
  final String title;
  final String subtitle;
  final IconData icon;
  const _PayOption(this.title, this.subtitle, this.icon);
}

const List<_PayOption> _payOptions = [
  _PayOption(
    'Cash on Delivery',
    'Pay the driver in cash when your food arrives',
    Icons.payments_outlined,
  ),
  _PayOption(
    'Card on Delivery',
    'Pay by card machine when your food arrives',
    Icons.credit_card,
  ),
  _PayOption(
    'Pay Online',
    'Card or EFT (demo only - no money is charged yet)',
    Icons.language,
  ),
];

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  String _method = _payOptions.first.title;
  bool _processing = false;

  @override
  void initState() {
    super.initState();

    // Pre-fill from the logged-in user's saved 
    
    AuthService.instance.getProfile().then((user) {
      if (user != null && mounted) {
        _nameController.text =
            '${user.firstName} ${user.lastName}'.trim();
        _phoneController.text = user.phone;
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;

    final cart = CartService.instance;

    if (cart.items.value.isEmpty) return;

    setState(() => _processing = true);

    try {
      // Simulated processing time.
      // Replace with your payment gateway call later.
      await Future.delayed(const Duration(seconds: 1));

      final order = OrdersService.instance.place(
        items: cart.items.value,
        total: cart.total,
        paymentMethod: _method,
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        address: _addressController.text.trim(),
        notes: _notesController.text.trim(),
        userEmail: AuthService.instance.email ?? '',
      );

      cart.clear();

      // Email the order confirmation to the logged-in user.
      final user = await AuthService.instance.getProfile();

      var emailNote = 'Log in to get an order confirmation email.';

      if (user != null) {
        final sent = await EmailService.sendOrderConfirmation(
          order: order,
          user: user,
        );

        emailNote = sent
            ? 'A confirmation email was sent to ${user.email}.'
            : 'We could not send the confirmation email.';
      }

      if (!mounted) return;

      setState(() => _processing = false);

      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 56,
          ),
          title: const Text('Order placed!'),
          content: Text(
            'Thank you, ${order.name}.\n\n'
            'Order number: ${order.id}\n'
            'Total: R ${order.total.toStringAsFixed(2)}\n'
            'Payment: ${order.paymentMethod}\n\n'
            '$emailNote',
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );

      if (!mounted) return;

      // Back to the home page.
      Navigator.of(context).popUntil((route) => route.isFirst);
    } catch (e) {
      if (!mounted) return;

      setState(() => _processing = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not complete your order: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartService.instance;
    final items = cart.items.value;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Checkout'),
      ),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // ---------- Order summary ----------
                  const Text(
                    'Order summary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          for (final item in items)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.quantity} x ${item.food.name}',
                                    ),
                                  ),
                                  Text(
                                    'R ${item.total.toStringAsFixed(2)}',
                                  ),
                                ],
                              ),
                            ),
                          const Divider(),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Total',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                'R ${cart.total.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ---------- Delivery details ----------
                  const Text(
                    'Delivery details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Full name',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty)
                            ? 'Please enter your name'
                            : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone number',
                      prefixIcon: Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      final digits =
                          (v ?? '').replaceAll(RegExp(r'\D'), '');

                      return digits.length < 10
                          ? 'Enter a valid phone number'
                          : null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _addressController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Delivery address',
                      prefixIcon: Icon(Icons.location_on_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 5)
                            ? 'Please enter your delivery address'
                            : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Notes for the restaurant (optional)',
                      prefixIcon: Icon(Icons.edit_note),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ---------- Payment method ----------
                  const Text(
                    'Payment method',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final option in _payOptions)
                    Card(
                      color: _method == option.title
                          ? Colors.green.shade50
                          : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: _method == option.title
                              ? Colors.green
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: ListTile(
                        leading: Icon(option.icon),
                        title: Text(option.title),
                        subtitle: Text(option.subtitle),
                        trailing: Icon(
                          _method == option.title
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          color: _method == option.title
                              ? Colors.green
                              : Colors.grey,
                        ),
                        onTap: () {
                          setState(() => _method = option.title);
                        },
                      ),
                    ),
                  const SizedBox(height: 20),

                  // ---------- Place order ----------
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _processing ? null : _placeOrder,
                      child: _processing
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Place Order - R ${cart.total.toStringAsFixed(2)}',
                              style: const TextStyle(fontSize: 16),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
    );
  }
}
