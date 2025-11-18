import 'package:flutter/material.dart';
import './reset_password_screen.dart';
import './signup_screen.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Image.asset(
                "images/flutter.png",
                width: 200,
              ),
            ),

            const SizedBox(height: 16),

            Center(
              child: Text(
                "Sign In",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            const SizedBox(height: 32),

            // Username field
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
              ),
            ),

            const SizedBox(height: 16),

            // Password field
            TextField(
              obscureText: true, // hides the text as dots
              decoration: InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 24),

            // Login Button
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => {
                        showDialog(
                          context: context,
                          builder: (BuildContext ctx) {
                            return const AlertDialog(
                              title: Text('Message'),
                              content: Text("Need to implement"),
                            );
                          },
                        ),
                      },
                      child: const Text("Login"),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Reset Password button
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: TextButton(
                      onPressed: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ResetPasswordScreen(),
                          ),
                        ),
                      },
                      child: const Text("Reset Password"),
                    ),
                  ),
                ),

                const SizedBox(width: 16.0),

                // Sign up button button
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen(),
                          ),
                        ),
                      },
                      child: const Text("Sign up"),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }
}
