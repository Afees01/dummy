import 'package:dummy/Widget/google_singin_button.dart';
import 'package:dummy/provider/auth_provider.dart';
import 'package:dummy/screen/Home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Center(
        child: provider.isLoading
            ? const CircularProgressIndicator()
            : GoogleSignInButton(
                isLoading: provider.isLoading,
                onPressed: () async {
                  await context.read<AuthProvider>().login();

                  if (context.read<AuthProvider>().isLoggedIn) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomeScreen(),
                      ),
                    );
                  }
                },
              ),
      ),
    );
  }
}
