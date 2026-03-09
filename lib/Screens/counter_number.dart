import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../counter_controller.dart';

class CounterNumber extends StatefulWidget {
  const CounterNumber({super.key});

  @override
  State<CounterNumber> createState() => _CounterNumberState();
}

class _CounterNumberState extends State<CounterNumber> {
  final CounterController _counterController = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    debugPrint("Hello");
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
        backgroundColor: Colors.green,
      ),
      body: Center(
          child:
          // Obx(()=>Text("Counter Number ${_counterController.count}"),)
          GetBuilder<CounterController>(builder: (counterController){
            return Text("Counter Number ${_counterController.count}");

          }
          )

      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _counterController.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}