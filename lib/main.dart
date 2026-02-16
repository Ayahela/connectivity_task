import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  late StreamSubscription<List<ConnectivityResult>> subscription;
  String connectionStatus = "Checking...";

  @override
  void initState() {
    super.initState();

    subscription = Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      setState(() {
        if (results.contains(ConnectivityResult.mobile)) {
          connectionStatus = "Connected to Mobile Data ";
        } else if (results.contains(ConnectivityResult.wifi)) {
          connectionStatus = "Connected to Wifi ";
        } else if (results.contains(ConnectivityResult.ethernet)) {
          connectionStatus = "Ethernet connection available";
        } else if (results.contains(ConnectivityResult.vpn)) {
          connectionStatus = "Vpn connection active";
        }else if (results.contains(ConnectivityResult.bluetooth)) {
          connectionStatus = "bluetooth connection available";
        } else if (results.contains(ConnectivityResult.other)) {
          connectionStatus =
              "Connected to a network which is not in the above mentioned networks";
        } else if (results.contains(ConnectivityResult.none)) {
          connectionStatus = "No Internet Connection ";
        }
      });
    });
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,
        body: AlertDialog(
          title: Text(
            "Connection Status",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            connectionStatus,
            style: TextStyle(color: Colors.purple, fontSize: 17),
          ),
        ),
      ),
    );
  }
}
