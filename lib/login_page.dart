import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameController = TextEditingController();
  final _villageController = TextEditingController();
  final _roleController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  bool otpSent = false;
  String? verificationId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Village Connect Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (!otpSent) ...[
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: _villageController,
                decoration: const InputDecoration(labelText: 'Village'),
              ),
              TextField(
                controller: _roleController,
                decoration: const InputDecoration(labelText: 'Role'),
              ),
              TextField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Phone (+91...)'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await FirebaseAuth.instance.verifyPhoneNumber(
                    phoneNumber: _phoneController.text,
                    verificationCompleted:
                        (PhoneAuthCredential credential) async {
                      await FirebaseAuth.instance
                          .signInWithCredential(credential);
                    },
                    verificationFailed: (FirebaseAuthException e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                            Text("Verification Failed: ${e.message}")),
                      );
                    },
                    codeSent: (String id, int? resendToken) {
                      setState(() {
                        verificationId = id;
                        otpSent = true;
                      });
                    },
                    codeAutoRetrievalTimeout: (String id) {},
                  );
                },
                child: const Text("Send OTP"),
              ),
            ] else ...[
              TextField(
                controller: _otpController,
                decoration: const InputDecoration(labelText: 'Enter OTP'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final credential = PhoneAuthProvider.credential(
                    verificationId: verificationId!,
                    smsCode: _otpController.text,
                  );
                  await FirebaseAuth.instance
                      .signInWithCredential(credential);
                  if (!mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage(
                        name: _nameController.text,
                        village: _villageController.text,
                        role: _roleController.text,
                      ),
                    ),
                  );
                },
                child: const Text("Verify OTP"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String name;
  final String village;
  final String role;

  const HomePage({
    super.key,
    required this.name,
    required this.village,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome")),
      body: Center(
        child: Text("Welcome $name from $village ($role)"),
      ),
    );
  }
}
