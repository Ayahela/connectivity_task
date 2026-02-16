import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'dart:async';
void main(){
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  String connectionStatus = "Checking...";
  @override
  void initState() {
    super.initState();
    checkInternet();
  }
  Future<void> checkInternet() async {
    List<ConnectivityResult> result = await Connectivity().checkConnectivity();

    setState(() {
      if (result.contains(ConnectivityResult.none)) {
        connectionStatus = "No Internet ❌";
      } else {
        connectionStatus = "Connected ✅";
      }
    });
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,
        body: AlertDialog(
          title: Text("connection"),
          content: Text(connectionStatus),
        ),
      ),

    );
  }
}
