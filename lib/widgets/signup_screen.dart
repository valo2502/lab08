import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
                "Sign Up",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            // TODO: Add some widgets here
            const SizedBox(height: 32),

            // Username field
            TextField(
              decoration: InputDecoration(
                labelText: "Username",
              ),
            ),

            const SizedBox(height: 16),

            // Email field
            TextField(
              obscureText: true, // hides the text as dots
              decoration: InputDecoration(
                labelText: "Email",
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

            // Sign Up button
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
                      child: const Text("Sign Up"),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Back button
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => {Navigator.pop(context)},
                      child: const Text("Back"),
                    ),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );

  }

}