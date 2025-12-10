import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();
    final completed = provider.totalCompletedToday;
    final total = provider.totalHabits;
    final progress = total > 0 ? completed / total : 0.0;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.teal.shade600, Colors.teal.shade400]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Today's Progress", style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('$completed of $total habits', style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 60, height: 60,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 6,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                    ),
                  ),
                  Text('${(progress * 100).toInt()}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildWeekDay('M', 0), _buildWeekDay('T', 1), _buildWeekDay('W', 2),
              _buildWeekDay('T', 3), _buildWeekDay('F', 4), _buildWeekDay('S', 5), _buildWeekDay('S', 6),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeekDay(String label, int dayOffset) {
    final today = DateTime.now().weekday - 1;
    final isToday = dayOffset == today;
    final isPast = dayOffset < today;

    return Column(
      children: [
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 4),
        Container(
          width: 28, height: 28,
          decoration: BoxDecoration(
            color: isToday ? Colors.white : (isPast ? Colors.white24 : Colors.transparent),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white38),
          ),
          child: isToday ? Icon(Icons.check, size: 16, color: Colors.teal.shade600) : null,
        ),
      ],
    );
  }
}
