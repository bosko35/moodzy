import 'package:get/get.dart';

class DynamicTranslations extends Translations {
  final Map<String, Map<String, String>> _keys = {};

  @override
  Map<String, Map<String, String>> get keys => _keys;

  void addTranslation(String lang, Map<String, String> translations) {
    if (_keys.containsKey(lang)) {
      _keys[lang]!.addAll(translations); // Update existing translations
    } else {
      _keys[lang] = translations; // Add new language
    }
  }

  void addTranslations(Map<String, Map<String, String>> map) {
    map.forEach((lang, translations) {
      if (_keys.containsKey(lang)) {
        _keys[lang]!.addAll(translations); // Update existing translations
      } else {
        _keys[lang] = translations; // Add new language
      }
    });
  }
}
