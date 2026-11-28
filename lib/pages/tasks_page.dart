import 'package:flutter/material.dart';
import '../models/student_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TextEditingController _searchController = TextEditingController();
  late final List<TaskItem> _tasks;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tasks = initialTasks
        .map(
          (t) => TaskItem(
            id: t.id,
            title: t.title,
            course: t.course,
            time: t.time,
            dayGroup: t.dayGroup,
            priority: t.priority,
            highlightTime: t.highlightTime,
            isCompleted: t.isCompleted,
          ),
        )
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<TaskItem> _filteredTasks(String group) {
    final q = _query.trim().toLowerCase();
    return _tasks.where((task) {
      if (task.dayGroup != group) return false;
      if (q.isEmpty) return true;
      return task.title.toLowerCase().contains(q) ||
          task.course.toLowerCase().contains(q);
    }).toList();
  }

  void _showAddTaskSheet() {
    final titleController = TextEditingController();
    final courseController = TextEditingController(text: 'CSE 464');
    TaskPriority selectedPriority = TaskPriority.medium;
    String selectedDay = 'TODAY';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Add New Task',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Task title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: courseController,
                    decoration: const InputDecoration(
                      labelText: 'Course code',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedDay,
                          decoration: const InputDecoration(
                            labelText: 'Day',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'TODAY', child: Text('Today')),
                            DropdownMenuItem(
                                value: 'TOMORROW', child: Text('Tomorrow')),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              setSheetState(() => selectedDay = val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<TaskPriority>(
                          value: selectedPriority,
                          decoration: const InputDecoration(
                            labelText: 'Priority',
                            border: OutlineInputBorder(),
                          ),
                          items: TaskPriority.values
                              .map((p) => DropdownMenuItem(
                                    value: p,
                                    child: Text(p.label),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setSheetState(() => selectedPriority = val);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        final text = titleController.text.trim();
                        if (text.isEmpty) return;
                        setState(() {
                          _tasks.add(
                            TaskItem(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              title: text,
                              course: courseController.text.trim().isEmpty
                                  ? 'CSE 464'
                                  : courseController.text.trim(),
                              time: '9:00 PM',
                              dayGroup: selectedDay,
                              priority: selectedPriority,
                            ),
                          );
                        });
                        Navigator.pop(ctx);
                      },
                      child: const Text('Add Task'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : AppColors.textPrimary;
    final todayTasks = _filteredTasks('TODAY');
    final tomorrowTasks = _filteredTasks('TOMORROW');

    return SafeArea(
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tasks',
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    HeaderIconButton(
                      icon: Icons.calendar_today_outlined,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Showing tasks for Fri, 13 Nov & Sat, 14 Nov'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDark ? const Color(0xFF334155) : AppColors.border,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search tasks, courses...',
                      hintStyle: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 14,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: AppColors.textMuted,
                        size: 20,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _buildGroupHeader(
                  label: 'TODAY · FRI, 13 NOV',
                  count: todayTasks.length,
                ),
                const SizedBox(height: 10),
                ...todayTasks.map((task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTaskCard(task, titleColor),
                    )),
                const SizedBox(height: 14),
                _buildGroupHeader(
                  label: 'TOMORROW · SAT, 14 NOV',
                  count: tomorrowTasks.length,
                ),
                const SizedBox(height: 10),
                ...tomorrowTasks.map((task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildTaskCard(task, titleColor),
                    )),
              ],
            ),
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: Material(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(16),
              elevation: 4,
              shadowColor: AppColors.primary.withValues(alpha: 0.4),
              child: InkWell(
                onTap: _showAddTaskSheet,
                borderRadius: BorderRadius.circular(16),
                child: const SizedBox(
                  width: 52,
                  height: 52,
                  child: Icon(Icons.add_rounded, color: Colors.white, size: 28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupHeader({required String label, required int count}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
        Text(
          '$count ${count == 1 ? 'TASK' : 'TASKS'}',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildTaskCard(TaskItem task, Color titleColor) {
    return AppCard(
      onTap: () => setState(() => task.isCompleted = !task.isCompleted),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: task.isCompleted ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: task.isCompleted
                    ? AppColors.primary
                    : const Color(0xFFCBD5E1),
                width: 1.6,
              ),
            ),
            child: task.isCompleted
                ? const Icon(Icons.check_rounded, size: 15, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    color: task.isCompleted ? AppColors.textMuted : titleColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 3),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                    children: [
                      TextSpan(text: '${task.course} · '),
                      TextSpan(
                        text: task.time,
                        style: TextStyle(
                          color: task.highlightTime && !task.isCompleted
                              ? AppColors.highText
                              : AppColors.textSecondary,
                          fontWeight: task.highlightTime && !task.isCompleted
                              ? FontWeight.w500
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          PriorityBadge(priority: task.priority),
        ],
      ),
    );
  }
}
