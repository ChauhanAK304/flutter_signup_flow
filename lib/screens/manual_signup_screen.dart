import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'user_details_screen.dart';

class ManualSignupScreen extends StatefulWidget {
  const ManualSignupScreen({super.key});

  @override
  State<ManualSignupScreen> createState() => _ManualSignupScreenState();
}

class _ManualSignupScreenState extends State<ManualSignupScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for real-time validation check
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _instaController = TextEditingController();
  final TextEditingController _ytController = TextEditingController();

  String? gender;
  DateTime? dob;
  bool _isFormValid = false;

  // Validation: User must be 13+ years old
  bool is13Plus(DateTime? date) {
    if (date == null) return false;
    final today = DateTime.now();
    int age = today.year - date.year;
    if (today.month < date.month || (today.month == date.month && today.day < date.day)) age--;
    return age >= 13;
  }

  // Function to validate form on every change
  void _validateForm() {
    setState(() {
      _isFormValid = _formKey.currentState?.validate() ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manual Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: _validateForm,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Full Name", hintText: "Enter full name"),
                validator: (v) => v == null || v.isEmpty ? "Full Name cannot be empty" : null,
              ),
              TextFormField(
                controller: _userController,
                decoration: const InputDecoration(labelText: "Username", hintText: "Min 3 characters"),
                validator: (v) => v != null && v.length < 3 ? "Minimum 3 characters required" : null,
              ),
              ListTile(
                title: Text(dob == null ? "Select Date of Birth" : DateFormat.yMMMd().format(dob!)),
                subtitle: (dob != null && !is13Plus(dob))
                    ? const Text("Must be 13+ years old", style: TextStyle(color: Colors.red)) : null,
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime(2010),
                    firstDate: DateTime(1950),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() => dob = picked);
                    _validateForm();
                  }
                },
              ),
              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(labelText: "Gender"),
                items: ["Male", "Female", "Other"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) {
                  setState(() => gender = v);
                  _validateForm();
                },
                validator: (v) => v == null ? "Gender is required" : null,
              ),
              TextFormField(
                controller: _instaController,
                decoration: const InputDecoration(labelText: "Instagram Username"),
                validator: (v) => v == null || v.isEmpty ? "Required" : null,
              ),
              TextFormField(
                controller: _ytController,
                decoration: const InputDecoration(labelText: "YouTube Username"),
                validator: (v) => v == null || v.isEmpty ? "Required" : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                // Disable button if form invalid or age
                onPressed: (_isFormValid && is13Plus(dob)) ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UserDetailsScreen(
                        signupType: "Manual", // [cite: 45]
                        data: {
                          "Full Name": _nameController.text,
                          "Username": _userController.text,
                          "DOB": DateFormat.yMMMd().format(dob!),
                          "Gender": gender,
                          "Instagram": _instaController.text,
                          "YouTube": _ytController.text,
                        },
                      ),
                    ),
                  );
                } : null,
                child: const Text("Signup"),
              )
            ],
          ),
        ),
      ),
    );
  }
}