import 'package:flutter/material.dart';
import 'package:machine_task_new/views/add_item/controller/add_item_provider.dart';
import 'package:machine_task_new/views/auth/controller/auth_provider.dart';
import 'package:machine_task_new/views/auth/screens/authentication_screen.dart';
import 'package:machine_task_new/views/home/controller/home_provider.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => AddItemProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Machine Task',

        home: const AuthenticationScreen(),
      ),
    );
  }
}
