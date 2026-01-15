import 'package:flutter/material.dart';
import 'package:machine_task_new/views/auth/controller/auth_provider.dart';
import 'package:machine_task_new/core/theme/app_colors.dart';
import 'package:provider/provider.dart';

class AuthenticationScreen extends StatelessWidget {
  const AuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: primaryColor,
      body: Consumer(
        builder: (context, value, child) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: provider.isLoading
                  ? CircularProgressIndicator()
                  : SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () {
                          provider.login(context);
                        },
                        child: Center(child: Text('Login')),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
