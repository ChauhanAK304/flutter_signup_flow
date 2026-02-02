import 'package:flutter/material.dart';

class UserDetailsScreen extends StatelessWidget {
  final String signupType;
  final Map<String, dynamic> data;

  const UserDetailsScreen({super.key, required this.signupType, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Details")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text("Signup Method: $signupType", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
              const Divider(),
              ...data.entries.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text("${e.key}: ${e.value}", style: const TextStyle(fontSize: 16)),
              )),
            ],
          ),
        ),
      ),
    );
  }
}