// Fichier: lib/task_viewmodel.dart

import 'package:flutter/material.dart';
import 'models/task.dart'; 

class TaskViewModel extends ChangeNotifier {
  late List<Task> liste; 

  TaskViewModel() {
    liste = [];
  }

  void addTask(Task task) {
    liste.add(task);
    notifyListeners();
  }

  // NOUVELLE MÉTHODE : Édition d'une tâche
  void editTask(Task updatedTask) {
    final index = liste.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      liste[index] = updatedTask; 
      notifyListeners();
    }
  }

  // NOUVELLE MÉTHODE : Suppression d'une tâche
  void deleteTask(int taskId) {
    liste.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  void generateTasks() {
    liste = Task.generateTask(50); 
    notifyListeners();
  }
}