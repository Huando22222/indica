import 'package:flutter/services.dart';

class KeyboardListener extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    print("find key pressed from a bit of processing with these two values\n " +
        oldValue.text +
        " vs " +
        newValue.text);
    return newValue;
  }
}
