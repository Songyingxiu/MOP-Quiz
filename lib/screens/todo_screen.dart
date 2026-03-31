import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Used for formatting dates

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  DateTime _selectedDate = DateTime.now();

  // Dummy data for our tasks
  final List<Map<String, dynamic>> _tasks = [
    {"title": "Rehearsal at Studio 707", "isCompleted": false},
    {"title": "Buy new guitar strings", "isCompleted": true},
    {"title": "Finish lyrics for new song", "isCompleted": false},
    {"title": "Call Hachi", "isCompleted": false},
  ];

  void _toggleTask(int index) {
    setState(() {
      _tasks[index]["isCompleted"] = !_tasks[index]["isCompleted"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "MANIFEST", // A cooler, edgier word for To-Do List
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Stylized Calendar Strip
          _buildCalendarStrip(),

          const SizedBox(height: 20),

          // 2. Section Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(
                  Icons.label_important,
                  color: Color(0xFF8B0000),
                  size: 20,
                ),
                const SizedBox(width: 10),
                Text(
                  "DAILY OBJECTIVES",
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // 3. The Task List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return _buildTaskCard(
                  task["title"],
                  task["isCompleted"],
                  index,
                );
              },
            ),
          ),
        ],
      ),
      // Floating Action Button to add tasks
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // In the future, you can add a dialog here to type a new task!
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "Add Task feature coming soon!",
                style: TextStyle(color: Colors.white),
              ),
              backgroundColor: Color(0xFF8B0000),
            ),
          );
        },
        backgroundColor: const Color(0xFF8B0000),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ), // Sharp edges
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildCalendarStrip() {
    // Generate the last 3 days, today, and the next 3 days
    List<DateTime> weekDays = List.generate(7, (index) {
      return DateTime.now().add(Duration(days: index - 3));
    });

    return Container(
      height: 90,
      margin: const EdgeInsets.only(top: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: weekDays.length,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemBuilder: (context, index) {
          DateTime date = weekDays[index];
          bool isSelected =
              date.day == _selectedDate.day &&
              date.month == _selectedDate.month;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = date;
              });
            },
            child: Container(
              width: 65,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF8B0000)
                    : const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF8B0000)
                      : const Color(0xFF2C2C2C),
                  width: 2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFF8B0000).withValues(alpha: 0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date).toUpperCase(), // 'MON', 'TUE'
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade500,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade300,
                      fontWeight: FontWeight.w900,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTaskCard(String title, bool isCompleted, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isCompleted ? const Color(0xFF2C2C2C) : Colors.grey.shade800,
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        onTap: () => _toggleTask(index),
        leading: GestureDetector(
          onTap: () => _toggleTask(index),
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: isCompleted ? const Color(0xFF8B0000) : Colors.transparent,
              border: Border.all(
                color: isCompleted
                    ? const Color(0xFF8B0000)
                    : Colors.grey.shade600,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: isCompleted
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isCompleted ? Colors.grey.shade600 : Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            // Adds a strike-through line if the task is done!
            decoration: isCompleted
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            decorationColor: Colors.grey.shade600,
            decorationThickness: 2.0,
          ),
        ),
      ),
    );
  }
}
