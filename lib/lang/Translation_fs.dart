import 'package:flutter/material.dart';
import 'package:fomes_mobile/lang/en.dart';
import 'package:fomes_mobile/lang/vn.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class Translation_service extends Translations {
  static final locale = Locale('vi', 'VN');
  static final fallBackLocale = Locale('vi', 'VN');

  final langs = ["Tiếng Việt", "English"];
  final locales = [Locale('vi', 'VN'), Locale('en', 'US')];
  @override

  // ignore: todo
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {'vi_VN': vi_VN, 'en_US': en_US};
  void changeLocale(String lang) {
    final local = getLocaleFromLang(lang);
    final box = GetStorage();
    box.write('lang_code', lang);
    Get.updateLocale(local);
  }

  Locale getLocaleFromLang(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale ?? locale;
  }

  Locale getCurrentLocale() {
    final defaultlocale = getLocaleFromLang(getCurrentLange());

    return defaultlocale;
  }

  String getCurrentLange() {
    final box = GetStorage();
    return box.read('lang_code') != null ? box.read('lang_code') : 'Tiếng Việt';
  }
}
