
import 'package:flutter/material.dart';

class ContainerVisibility extends StatefulWidget {
  const ContainerVisibility({super.key});

  @override
  State<ContainerVisibility> createState() => _ContainerVisibilityState();
}

class _ContainerVisibilityState extends State<ContainerVisibility> {

  double opacity = 0.4;
  @override
  Widget build(BuildContext context) {
    print("Hello");
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            color: Colors.red.withOpacity(opacity),
          ),
          Slider(value: opacity, onChanged: (value){
            print(value);
            setState(() {
              opacity = value;
            });

          })
        ],
      ),
    );
  }
}
