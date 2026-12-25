import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

late final Client client;

Future<void> initializeServerpodClient() async {
  client = Client(
    await getServerUrl(),
  )..connectivityMonitor = FlutterConnectivityMonitor();
}
