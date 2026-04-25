import 'package:flutter/material.dart';

enum TaskPriority { low, medium, high }

class TaskModel {
  final int id;
  final String title;
  final DateTime date;
  final TaskPriority priority;
  bool isDone;

  TaskModel({
    required this.id,
    required this.title,
    required this.date,
    this.priority = TaskPriority.medium,
    this.isDone = false,
  });
}

List<TaskModel> dummyTasks = [
  TaskModel(
    id: 1,
    title: 'Finish Flutter Project UI',
    date: DateTime.now().add(const Duration(hours: 2)),
    priority: TaskPriority.high,
  ),
  TaskModel(
    id: 2,
    title: 'Review Computer Architecture',
    date: DateTime.now().add(const Duration(days: 1)),
    priority: TaskPriority.medium,
    isDone: true,
  ),
  TaskModel(
    id: 3,
    title: 'Buy New Lenovo Charger',
    date: DateTime.now().add(const Duration(days: 2)),
    priority: TaskPriority.low,
  ),
  TaskModel(
    id: 4,
    title: 'Mobile App Exam Prep',
    date: DateTime.now().add(const Duration(hours: 5)),
    priority: TaskPriority.high,
  ),
];