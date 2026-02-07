import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:state_management_with_getx/counter_controller.dart';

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
      home: CounterNumber(),
    );
  }
}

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

