import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ProfilePage extends StatefulWidget {
  final String name;
  final String lastName;
  final String email;
  final String phoneNumber;

  const ProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.lastName,
  });

  @override
  // ignore: library_private_types_in_public_api
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.name;
    _lastNameController.text = widget.lastName;
    _emailController.text = widget.email.isNotEmpty
        ? widget.email
        : (AuthService.instance.email ?? '');
    _phoneController.text = widget.phoneNumber;
    _loadProfile(); // fill in the saved details from Firebase
    _passwordController.text = ''; // Initialize password field as empty
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final user = await AuthService.instance.getProfile();
    if (user == null || !mounted) return;
    setState(() {
      if (_nameController.text.isEmpty) _nameController.text = user.firstName;
      if (_lastNameController.text.isEmpty) {
        _lastNameController.text = user.lastName;
      }
      if (_phoneController.text.isEmpty) _phoneController.text = user.phone;
    });
  }

  Future<void> _saveProfile() async {
    final error = await AuthService.instance.updateProfile(
      firstName: _nameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    String? passwordError;
    if (error == null && _passwordController.text.isNotEmpty) {
      passwordError =
          await AuthService.instance.changePassword(_passwordController.text);
    }

    if (!mounted) return;
    final failure = error ?? passwordError;
    if (failure == null) _passwordController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(failure ?? 'Profile Updated')),
    );
  }

  InputDecoration _fieldDecoration(String label, IconData icon,
      {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade700,
              Colors.lightBlue.shade400,
              Colors.green.shade400,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ---------- Profile picture ----------
CircleAvatar(
  radius: 55,
  backgroundColor: Colors.white,
  child: Text(
    'P',
    style: TextStyle(
      color: Colors.blue.shade700,
      fontSize: 55,
      fontWeight: FontWeight.bold,
    ),
  ),
),
const SizedBox(height: 20),
                    const SizedBox(height: 20),

                    // ---------- Form card ----------
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            // ignore: deprecated_member_use
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'My Profile',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'View and update your details',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            controller: _nameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: _fieldDecoration(
                                'First Name', Icons.person_outline),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _lastNameController,
                            textCapitalization: TextCapitalization.words,
                            decoration: _fieldDecoration(
                                'Last Name', Icons.person_outline),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _emailController,
                            readOnly: true,
                            keyboardType: TextInputType.emailAddress,
                            decoration:
                                _fieldDecoration('Email', Icons.email_outlined),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: _fieldDecoration(
                                'Phone Number', Icons.phone_outlined),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: _fieldDecoration(
                              'New password (optional)',
                              Icons.lock_outline,
                              suffixIcon: IconButton(
                                icon: Icon(_obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _saveProfile,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade600,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Save Profile',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton.icon(
                              onPressed: () async {
                                await AuthService.instance.logout();
                                if (!mounted) return;
                                // The app gate shows the login page once
                                // signed out. Close the pages above it.
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                              },
                              icon: const Icon(Icons.logout),
                              label: const Text(
                                'LogOut',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.blue.shade700,
                                side: BorderSide(
                                    color: Colors.blue.shade700, width: 2),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}