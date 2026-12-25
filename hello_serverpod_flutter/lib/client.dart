import 'package:flutter/foundation.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

const serverUrl = 'https://quotebridge-manthan.api.serverpod.space';

late final Client client;

Future<void> initializeClient() async {
  client = Client(serverUrl)
    ..cookieAuth = kIsWeb
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  // Restore an existing sign-in session, if one is saved on this device/browser.
  await client.auth.initialize();
}
