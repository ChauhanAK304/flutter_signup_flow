import 'package:flutter/material.dart';
import '../services/google_auth_service.dart';
import 'manual_signup_screen.dart';
import 'user_details_screen.dart';

class SignupSelectionScreen extends StatelessWidget {
  const SignupSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account",style: TextStyle(fontSize: 30),)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Welcome! Please choose a signup method",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),

            // Google Signup Button
            ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: const Text("Continue with Google"),
              onPressed: () async {
                final user = await GoogleAuthService.signInWithGoogle();
                if (user != null && context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => UserDetailsScreen(
                        signupType: "Google",
                        data: {
                          "Full Name": user.displayName ?? "N/A",
                          "Email": user.email ?? "N/A",
                        },
                      ),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            // Manual Signup Button
            OutlinedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Sign up Manually"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManualSignupScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}