import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


import 'task_model.dart';

import 'package:pro_test/profilescreen.dart';
import 'package:pro_test/settingscreen.dart';
import 'package:pro_test/task_details_screen.dart';
import 'addtaskscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int get doneCount => dummyTasks.where((task) => task.isDone).length;
  int get pendingCount => dummyTasks.where((task) => !task.isDone).length;

  final dateFormat = DateFormat('EEE, d MMM');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dateFormat.format(DateTime.now()),
                style: const TextStyle(color: Colors.grey, fontSize: 14)),
            const Text('Dashboard',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen())),
          ),
          IconButton(
            icon: const Icon(CupertinoIcons.slider_horizontal_3, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen())),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _buildStatCard('Pending', pendingCount.toString(), Colors.grey[700]!)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('Done', doneCount.toString(), const Color(0xFFFF4B2B))),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Today's Focus", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              ),
            ),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dummyTasks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final task = dummyTasks[index];
                return _buildTaskCard(task, index);
              },
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF4B2B),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddTaskScreen())),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF1D1D23), borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ]),
          const SizedBox(height: 10),
          Text(count, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildTaskCard(TaskModel task, int index) {
    const orangeColor = Color(0xFFFF4B2B);
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => TaskDetailsScreen(task: task))),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFF1D1D23), borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  dummyTasks[index].isDone = !dummyTasks[index].isDone;
                });
              },
              child: Container(
                width: 25, height: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: task.isDone ? orangeColor : Colors.grey[700]!, width: 2),
                  color: task.isDone ? orangeColor : Colors.transparent,
                ),
                child: task.isDone ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: task.isDone ? Colors.grey : Colors.white,
                          decoration: task.isDone ? TextDecoration.lineThrough : null
                      )),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time_outlined, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(DateFormat('h:mm a').format(task.date), style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      const Spacer(),
                      Container(
                          width: 8, height: 8,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: task.priority == TaskPriority.high ? Colors.red :
                              task.priority == TaskPriority.medium ? Colors.orange : Colors.green
                          )),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}