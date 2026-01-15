import 'dart:developer';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:machine_task_new/service/backend_service.dart';
import 'package:machine_task_new/service/local_storage_service.dart';
import 'package:machine_task_new/views/home/screens/home_screen.dart';

class AuthProvider extends ChangeNotifier {
  final BackendService _backendService = BackendService();
  final LocalStorageService _localStorageService = LocalStorageService();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Future<void> login(BuildContext context) async {
    log('Login button pressed');
    _isLoading = true;
    notifyListeners();
    final encodedTokenKey = base64Encode('siyads@123'.codeUnits);
    const testUserGuid = 'd290f1ee-6c54-4b01-90e6-d701748f0851';
    final String? token = await _backendService.generateToken({
      'TokenKey': encodedTokenKey,
      'UserGuid': testUserGuid,
    });
    //currently have issue with token generation api its returning
    // "success: false, message: An error occurred while generating the token,
    // data: null, errors: [Arithmetic operation resulted in an overflow.
    // " with the status code of 200(success) .
    if (token == null) {
      log('Token generation failed');
      _isLoading = false;
      notifyListeners();
      showsnackBar(
        context,
        'Failed to generate token.... Navigating to Home Screen for explor UI',
      );
      await Future.delayed(
        const Duration(seconds: 2),
      ); // Simulate network delay
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      _localStorageService.saveToken(token);
      log('Generated Token: $token');
      // await _backendService.login(token);
    }
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay

    _isLoading = false;
    notifyListeners();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  void showsnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
