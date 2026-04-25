import 'package:flutter/material.dart';
import 'task_model.dart'; // ده المصدر الأساسي للـ TaskPriority والـ dummyTasks

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _titleController = TextEditingController();

  // هنا بنستخدم الـ TaskPriority اللي جاية من ملف الـ model
  TaskPriority selectedPriority = TaskPriority.medium;
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color orangeColor = const Color(0xFFFF4B2B);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Create New Task'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Task Title', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'What needs to be done?',
                hintStyle: const TextStyle(color: Color(0xFF444444)),
                filled: true,
                fillColor: const Color(0xFF1D1D23),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _buildPickerTile(
                    label: 'Date',
                    value: "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    icon: Icons.calendar_today,
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                              colorScheme: ColorScheme.dark(primary: orangeColor),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildPickerTile(
                    label: 'Time',
                    value: selectedTime.format(context),
                    icon: Icons.access_time,
                    onTap: () async {
                      TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: selectedTime,
                        builder: (context, child) {
                          return Theme(
                            data: ThemeData.dark().copyWith(
                              colorScheme: ColorScheme.dark(primary: orangeColor),
                            ),
                            child: child!,
                          );
                        },
                      );
                      if (picked != null) setState(() => selectedTime = picked);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            const Text('Priority', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildPriorityChip(TaskPriority.low, "Low", Colors.green),
                _buildPriorityChip(TaskPriority.medium, "Medium", Colors.orange),
                _buildPriorityChip(TaskPriority.high, "High", Colors.red),
              ],
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: orangeColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  // هنا بنضيف التاسك الجديد للـ dummyTasks عشان يظهر في الهوم
                  if (_titleController.text.isNotEmpty) {
                    dummyTasks.add(
                      TaskModel(
                        id: DateTime.now().millisecondsSinceEpoch,
                        title: _titleController.text,
                        date: DateTime(
                          selectedDate.year,
                          selectedDate.month,
                          selectedDate.day,
                          selectedTime.hour,
                          selectedTime.minute,
                        ),
                        priority: selectedPriority,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('CREATE TASK',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // الـ Widgets المساعدة (PickerTile & PriorityChip) بتفضل زي ما هي تحت...
  Widget _buildPickerTile({required String label, required String value, required IconData icon, required VoidCallback onTap}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: const Color(0xFF1D1D23), borderRadius: BorderRadius.circular(15)),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFFFF4B2B), size: 18),
                const SizedBox(width: 10),
                Text(value, style: const TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriorityChip(TaskPriority priority, String label, Color color) {
    bool isSelected = selectedPriority == priority;
    return GestureDetector(
      onTap: () => setState(() => selectedPriority = priority),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color : const Color(0xFF1D1D23),
          borderRadius: BorderRadius.circular(30),
          border: isSelected ? null : Border.all(color: Colors.grey[800]!),
        ),
        child: Text(label,
            style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontWeight: FontWeight.bold)),
      ),
    );
  }
}