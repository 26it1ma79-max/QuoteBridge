import 'package:flutter/material.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';

import 'client.dart';
import 'screens/login_screen.dart';
import 'screens/role_selection_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const QuoteBridgeApp());
}

class QuoteBridgeApp extends StatelessWidget {
  const QuoteBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuoteBridge',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3157D5),
      ),
      home: ValueListenableBuilder(
        valueListenable: client.auth.authInfoListenable,
        builder: (context, authInfo, _) {
          if (authInfo == null) {
            return const LoginScreen();
          }
          return const RoleSelectionScreen();
        },
      ),
    );
  }
}
