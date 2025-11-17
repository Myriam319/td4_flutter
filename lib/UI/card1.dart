// Fichier: lib/UI/card1.dart (Ecran1)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import 'detail.dart';
import '../task_viewmodel.dart'; 
import 'add_task.dart'; // Import du formulaire (TaskFormScreen est défini dedans)

class Ecran1 extends StatelessWidget {
  const Ecran1({super.key}); 

  // Méthode pour afficher le dialogue de confirmation de suppression
  void _confirmDelete(BuildContext context, Task task, TaskViewModel viewModel) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Supprimer la Tâche ?'),
          content: Text('Êtes-vous sûr de vouloir supprimer la tâche "${task.title}" ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                viewModel.deleteTask(task.id);
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // Méthode pour naviguer vers l'édition
  void _navigateToEdit(BuildContext context, Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // Passe la tâche au TaskFormScreen pour l'édition
        builder: (context) => TaskFormScreen(taskToEdit: task),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Task> tasks = context.watch<TaskViewModel>().liste;
    final viewModel = context.read<TaskViewModel>();

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (BuildContext context, int index) {
        final Task task = tasks[index];
        
        return Card(
          color: task.color.withOpacity(0.1),
          elevation: 7,
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: task.color,
              child: Text(task.id.toString()),
            ),
            title: Text(task.title),
            subtitle: Text(task.tags.join(" ")),
            
            // Remplacement du trailing par une Row contenant les deux boutons
            trailing: SizedBox(
              width: 100, 
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bouton Éditer
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _navigateToEdit(context, task),
                  ),
                  // Bouton Supprimer
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _confirmDelete(context, task, viewModel),
                  ),
                ],
              ),
            ),
            
            // Conserve la navigation vers l'écran Detail
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Detail(task: task), 
                ),
              );
            },
          ),
        );
      },
    );
  }
}