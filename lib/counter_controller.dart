import 'package:get/get.dart';

// //Reactive Approach
// class CounterController{
//
//   RxInt _count =0.obs;
//
//   RxInt get count => _count;
//
//   void increment(){
//     _count++;
//   }
//
//   void decrement(){
//     _count--;
//   }
// }

class CounterController extends GetxController{

  RxInt _count =0.obs;

  RxInt get count => _count;

  void increment(){
    _count++;
    update();
  }

  void decrement(){
    _count--;
    update();
  }
}