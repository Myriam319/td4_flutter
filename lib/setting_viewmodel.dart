// Fichier: lib/setting_viewmodel.dart

import 'package:flutter/foundation.dart';
import 'setting_repository.dart'; // Assurez-vous d'avoir ce fichier

class SettingViewModel extends ChangeNotifier {
  late bool _isDark;
  late SettingRepository _settingRepository;

  bool get isDark => _isDark;

  SettingViewModel() {
    _isDark = false;
    _settingRepository = SettingRepository();
    getSettings();
  }

  // Setter : Modifie l'état et le notifie
  set isDark(bool value) {
    _isDark = value;
    _settingRepository.saveSettings(value);
    notifyListeners();
  }

  void getSettings() async {
    _isDark = await _settingRepository.getSettings();
    notifyListeners();
  }
}