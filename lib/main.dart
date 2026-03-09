import 'package:flutter/material.dart';
import 'package:state_management_with_getx/Screens/container_visibility.dart';
import 'Screens/counter_number.dart';

void main(){
  runApp(const CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ContainerVisibility(),
    );
  }
}


