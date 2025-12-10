import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/habit.dart';
import '../providers/habit_provider.dart';

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final _nameController = TextEditingController();
  IconData _selectedIcon = Icons.fitness_center;
  Color _selectedColor = Colors.teal;

  final _icons = [
    Icons.fitness_center, Icons.water_drop, Icons.book, Icons.bedtime,
    Icons.self_improvement, Icons.directions_run, Icons.restaurant,
    Icons.code, Icons.music_note, Icons.brush,
  ];

  final _colors = [
    Colors.teal, Colors.blue, Colors.purple, Colors.orange,
    Colors.pink, Colors.green, Colors.red, Colors.indigo,
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty) return;
    
    final habit = Habit(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      icon: _selectedIcon,
      color: _selectedColor,
    );
    context.read<HabitProvider>().addHabit(habit);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Habit')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Habit Name', border: OutlineInputBorder(), hintText: 'e.g., Exercise, Read, Meditate'),
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 24),
          const Text('Choose Icon', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12, runSpacing: 12,
            children: _icons.map((icon) => GestureDetector(
              onTap: () => setState(() => _selectedIcon = icon),
              child: Container(
                width: 50, height: 50,
                decoration: BoxDecoration(
                  color: _selectedIcon == icon ? _selectedColor.withOpacity(0.2) : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  border: _selectedIcon == icon ? Border.all(color: _selectedColor, width: 2) : null,
                ),
                child: Icon(icon, color: _selectedIcon == icon ? _selectedColor : Colors.grey),
              ),
            )).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Choose Color', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12, runSpacing: 12,
            children: _colors.map((color) => GestureDetector(
              onTap: () => setState(() => _selectedColor = color),
              child: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                  border: _selectedColor == color ? Border.all(color: Colors.black, width: 3) : null,
                ),
                child: _selectedColor == color ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
              ),
            )).toList(),
          ),
          const SizedBox(height: 32),
          FilledButton(onPressed: _submit, child: const Padding(padding: EdgeInsets.all(16), child: Text('Create Habit'))),
        ],
      ),
    );
  }
}
