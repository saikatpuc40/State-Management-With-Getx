
import 'package:get/get.dart';

// class VisibilityController{
//   RxDouble opacity = 0.4.obs;
//
//   setOpacity(double value){
//     opacity.value = value;
//   }
// }


class VisibilityController extends GetxController{
  RxDouble opacity = 0.4.obs;

  setOpacity(double value){
    opacity.value = value;
    update();
  }
}