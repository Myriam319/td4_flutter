// Fichier: lib/models/task.dart

import 'package:flutter/material.dart';

class Task {
  final int id;
  final String title;
  final List<String> tags;
  final int nbhours;
  final int difficulty;
  final String description;
  final Color color;

  static int nb = 0; 

  // ✅ Constructeur const (bonne pratique)
  const Task({
    required this.id,
    required this.title,
    required this.tags,
    required this.nbhours,
    required this.difficulty,
    required this.description,
    this.color = Colors.blueGrey, 
  });

  // 💡 AJOUT/VÉRIFICATION: Factory pour la création depuis JSON (nécessaire pour card2.dart)
  factory Task.fromJson(Map<String, dynamic> json) {
    // Les valeurs par défaut sont ajoutées au cas où les champs JSON seraient manquants
    return Task(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? 'No Title',
      tags: List<String>.from(json['tags'] ?? []),
      nbhours: json['nbhours'] as int? ?? 1,
      difficulty: json['difficulty'] as int? ?? 1,
      description: json['description'] as String? ?? 'No description',
      // Tente de récupérer la couleur par défaut si elle existe, sinon utilise une couleur par défaut
      color: Colors.blueGrey, 
    );
  }
  
  factory Task.newTask() {
    nb++; 
    return Task(
      id: nb, 
      title: 'title $nb', 
      tags: ['tags $nb'], 
      nbhours: nb, 
      difficulty: nb % 5 + 1,
      description: 'description $nb',
      color: Colors.blueGrey, 
    );
  }
  
  static List<Task> generateTask(int count) {
      nb = 0;
      return List.generate(count, (index) {
          nb++;
          return Task(
              id: nb,
              title: 'Tâche générée $nb',
              tags: ['Tag A', 'Tag ${nb % 3}'],
              nbhours: (nb * 2) % 10 + 1,
              difficulty: nb % 5 + 1,
              description: 'Ceci est la description de la tâche générée numéro $nb.',
              color: [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple][nb % 5],
          );
      });
  }
}
