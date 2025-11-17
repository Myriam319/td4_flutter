// Fichier: lib/main.dart (MultiProvider)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'UI/mytheme.dart';
import 'UI/home.dart';
import 'setting_viewmodel.dart';
import 'task_viewmodel.dart'; // Import du TaskViewModel

void main() {
  runApp(const MyTD2());
}

class MyTD2 extends StatelessWidget {
  const MyTD2({super.key});

  @override
  Widget build(BuildContext context) {
    // Utilisation de MultiProvider pour fournir plusieurs ViewModels
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingViewModel>(
          create: (_) {
            SettingViewModel settingViewModel = SettingViewModel();
            return settingViewModel;
          },
        ),
        ChangeNotifierProvider<TaskViewModel>(
          create: (_) {
            TaskViewModel taskViewModel = TaskViewModel();
            taskViewModel.generateTasks(); // Charge les tâches initiales
            return taskViewModel;
          },
        ),
      ],
      // Consumer écoute uniquement le SettingViewModel pour mettre à jour le thème
      child: Consumer<SettingViewModel>(
        builder: (context, notifier, child) {
          return MaterialApp(
            theme: notifier.isDark ? MyTheme.dark() : MyTheme.light(),
            title: 'TD2',
            home: const Home(), // Utilise le constructeur const
          );
        },
      ),
    );
  }
}