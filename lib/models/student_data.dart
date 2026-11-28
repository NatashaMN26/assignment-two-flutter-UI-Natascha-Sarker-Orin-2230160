import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Student profile information used across Home and Profile pages.
class StudentProfile {
  static const String name = 'Natascha Sarker Orin';
  static const String initials = 'NSO';
  static const String id = '2230160';
  static const String email = '2230160@iub.edu.bd';
  static const String phone = '01894893122';
  static const String department = 'CSE';
  static const String semester = '12th';
}

enum TaskPriority { high, medium, low }

extension TaskPriorityStyle on TaskPriority {
  String get label => switch (this) {
        TaskPriority.high => 'High',
        TaskPriority.medium => 'Medium',
        TaskPriority.low => 'Low',
      };

  Color get bgColor => switch (this) {
        TaskPriority.high => AppColors.highBg,
        TaskPriority.medium => AppColors.mediumBg,
        TaskPriority.low => AppColors.lowBg,
      };

  Color get textColor => switch (this) {
        TaskPriority.high => AppColors.highText,
        TaskPriority.medium => AppColors.mediumText,
        TaskPriority.low => AppColors.lowText,
      };

  Color get barColor => switch (this) {
        TaskPriority.high => AppColors.highBar,
        TaskPriority.medium => AppColors.mediumBar,
        TaskPriority.low => AppColors.lowText,
      };
}

class TaskItem {
  final String id;
  final String title;
  final String course;
  final String time;
  final String dayGroup; // 'TODAY' or 'TOMORROW'
  final TaskPriority priority;
  final bool highlightTime;
  bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.course,
    required this.time,
    required this.dayGroup,
    required this.priority,
    this.highlightTime = false,
    this.isCompleted = false,
  });
}

class CourseProgress {
  final String codeNumber;
  final String title;
  final String nextItem;
  final int percentage;
  final Color accentColor;
  final Color badgeBg;

  const CourseProgress({
    required this.codeNumber,
    required this.title,
    required this.nextItem,
    required this.percentage,
    required this.accentColor,
    required this.badgeBg,
  });
}

final List<TaskItem> initialTasks = [
  TaskItem(
    id: 't1',
    title: 'Lab 6: Navigation and routing',
    course: 'CSE 464',
    time: '11:59 PM',
    dayGroup: 'TODAY',
    priority: TaskPriority.high,
    highlightTime: true,
  ),
  TaskItem(
    id: 't2',
    title: 'Read chapter 7: Normalization',
    course: 'CSE 303',
    time: '6:00 PM',
    dayGroup: 'TODAY',
    priority: TaskPriority.medium,
  ),
  TaskItem(
    id: 't3',
    title: 'Submit quiz 3 reflection',
    course: 'MAT 212',
    time: '2:00 PM',
    dayGroup: 'TODAY',
    priority: TaskPriority.low,
    isCompleted: true,
  ),
  TaskItem(
    id: 't4',
    title: 'ER diagram for library system',
    course: 'CSE 303',
    time: '5:00 PM',
    dayGroup: 'TOMORROW',
    priority: TaskPriority.medium,
  ),
  TaskItem(
    id: 't5',
    title: 'Watch lecture 9',
    course: 'CSE 464',
    time: '8:00 PM',
    dayGroup: 'TOMORROW',
    priority: TaskPriority.low,
  ),
];

const List<CourseProgress> sampleCourses = [
  CourseProgress(
    codeNumber: '464',
    title: 'CSE 464 · Mobile Dev',
    nextItem: 'Next: Lab 6, today',
    percentage: 72,
    accentColor: AppColors.primary,
    badgeBg: AppColors.primaryTint,
  ),
  CourseProgress(
    codeNumber: '303',
    title: 'CSE 303 · Databases',
    nextItem: 'Next: ER diagram, Sat',
    percentage: 58,
    accentColor: AppColors.mediumBar,
    badgeBg: AppColors.mediumBg,
  ),
  CourseProgress(
    codeNumber: '212',
    title: 'MAT 212 · Linear Algebra',
    nextItem: 'Next: Problem set 4, Mon',
    percentage: 84,
    accentColor: AppColors.lowText,
    badgeBg: AppColors.lowBg,
  ),
];
