import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNav_Controller extends GetxController {
  Color colorActive = Colors.cyan;

  RxInt tabIndex = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
    update();
  }
}

class panelFuntion_Controller extends GetxController {
  RxInt indexButton = 0.obs;
  changeIndex(int index) {
    indexButton.value = index;
    update();
  }
}

class Global_Controller extends GetxController {
  RxString lang_code = 'Tiếng Việt'.obs;
  RxBool isDisconnectServer = false.obs;
  RxBool isShowSnackbar = true.obs;
}

class Calendar_Gbl extends GetxController {
  //calendar
  DateTime focusedDay = DateTime.now();
  DateTime selectedDay = DateTime.now();
  get GetselectDay =>
      new DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
  void UpdateFocusedDay(DateTime _focusedDay) {
    focusedDay = _focusedDay;
    update();
  }

  void UpdateSelectDay(DateTime _selectDay) {
    selectedDay = _selectDay;
    update();
  }
  //
}
