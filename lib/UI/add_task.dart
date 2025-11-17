// Fichier: lib/UI/task_form_screen.dart (Remplace l'ancien add_task.dart)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../task_viewmodel.dart'; 
import '../models/task.dart';

// La Task est optionnelle. Si fournie, c'est une édition. Si null, c'est un ajout.
class TaskFormScreen extends StatefulWidget {
  final Task? taskToEdit; 
  
  const TaskFormScreen({super.key, this.taskToEdit});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _hoursController;
  late int _difficulty;
  
  bool get isEditing => widget.taskToEdit != null;

  @override
  void initState() {
    super.initState();
    final task = widget.taskToEdit;
    
    // Initialise les contrôleurs avec les valeurs de la tâche à éditer ou des valeurs par défaut
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController = TextEditingController(text: task?.description ?? '');
    _hoursController = TextEditingController(text: task?.nbhours.toString() ?? '1');
    _difficulty = task?.difficulty ?? 1; // Difficulté par défaut
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final int newId = isEditing ? widget.taskToEdit!.id : Task.nb + 1;
      
      final Task newTask = Task(
        id: newId, 
        title: _titleController.text,
        description: _descriptionController.text,
        nbhours: int.tryParse(_hoursController.text) ?? 1,
        difficulty: _difficulty,
        tags: isEditing ? widget.taskToEdit!.tags : const ['New'], 
        color: isEditing ? widget.taskToEdit!.color : Colors.blueAccent, 
      );
      
      final viewModel = context.read<TaskViewModel>();

      if (isEditing) {
        viewModel.editTask(newTask); // Appel de la méthode d'édition
      } else {
        Task.nb = newId; // Met à jour le compteur statique pour éviter les doublons
        viewModel.addTask(newTask); // Appel de la méthode d'ajout
      }
      
      Navigator.pop(context); // Retour à l'écran précédent
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Éditer la Tâche' : 'Ajouter une Nouvelle Tâche'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Champ Titre
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Titre'),
                validator: (value) => (value == null || value.isEmpty) ? 'Veuillez entrer un titre' : null,
              ),
              const SizedBox(height: 16),
              
              // Champ Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Champ Nombre d'heures
              TextFormField(
                controller: _hoursController,
                decoration: const InputDecoration(labelText: 'Heures Estimées'),
                keyboardType: TextInputType.number,
                validator: (value) => (value == null || int.tryParse(value) == null || int.parse(value) <= 0) 
                  ? 'Entrez un nombre d\'heures valide (> 0)' : null,
              ),
              const SizedBox(height: 16),

              // Champ Difficulté (Dropdown)
              DropdownButtonFormField<int>(
                decoration: const InputDecoration(labelText: 'Difficulté (1-5)'),
                value: _difficulty,
                items: List.generate(5, (index) => index + 1)
                    .map((e) => DropdownMenuItem(value: e, child: Text(e.toString())))
                    .toList(),
                onChanged: (int? newValue) {
                  setState(() {
                    _difficulty = newValue!;
                  });
                },
              ),
              const SizedBox(height: 32),

              // Bouton de soumission
              ElevatedButton(
                onPressed: _submitForm,
                child: Text(isEditing ? 'Sauvegarder les Modifications' : 'Créer la Tâche'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}