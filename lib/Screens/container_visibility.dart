
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:state_management_with_getx/visibility_controller.dart';

class ContainerVisibility extends StatefulWidget {
  const ContainerVisibility({super.key});

  @override
  State<ContainerVisibility> createState() => _ContainerVisibilityState();
}

class _ContainerVisibilityState extends State<ContainerVisibility> {

  VisibilityController visibilityController = Get.put(VisibilityController());

  @override
  Widget build(BuildContext context) {
    print("Hello");
    return Scaffold(
      body: Column(
        children: [
          // Obx(()=>Container(
          //   width: 100,
          //   height: 100,
          //   color: Colors.red.withValues(alpha: visibilityController.opacity.value),
          // ),),
          // Obx(()=> Slider(value: visibilityController.opacity.value, onChanged: (value){
          //   print(value);
          //   visibilityController.setOpacity(value);
          // }))
          GetBuilder<VisibilityController>(builder: (visibilityController){
            return Container(
              width: 100,
              height: 100,
              color: Colors.red.withValues(alpha: visibilityController.opacity.value),
            );
          }),
          GetBuilder<VisibilityController>(builder: (visibilityController){
            return Slider(value: visibilityController.opacity.value, onChanged: (value){
              print(value);
              visibilityController.setOpacity(value);
            });
          })
        ],
      ),
    );
  }
}
