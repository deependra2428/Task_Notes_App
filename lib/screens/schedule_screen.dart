import 'package:flutter/material.dart';
import '../app_state.dart';
import 'package:intl/intl.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    appState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _tabController.dispose();
    appState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tasks = appState.tasks;
    final now = DateTime.now();
    
    final todayTasks = tasks.where((t) {
      return t.date.year == now.year && t.date.month == now.month && t.date.day == now.day;
    }).toList();
    
    final upcomingTasks = tasks.where((t) {
      final today = DateTime(now.year, now.month, now.day);
      final taskDay = DateTime(t.date.year, t.date.month, t.date.day);
      return taskDay.isAfter(today);
    }).toList();

    // Sort by date/time
    todayTasks.sort((a, b) => a.date.compareTo(b.date));
    upcomingTasks.sort((a, b) => a.date.compareTo(b.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule'),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Today'),
            Tab(text: 'Upcoming'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTaskList(todayTasks, 'No tasks scheduled for today.'),
          _buildTaskList(upcomingTasks, 'No upcoming tasks.'),
        ],
      ),
    );
  }

  Widget _buildTaskList(List tasks, String emptyMsg) {
    if (tasks.isEmpty) {
      return Center(child: Text(emptyMsg));
    }
    
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return ListTile(
          leading: const Icon(Icons.event),
          title: Text(task.title),
          subtitle: Text(DateFormat('MMM dd, yyyy - hh:mm a').format(task.date)),
          trailing: task.isCompleted ? const Icon(Icons.check_circle, color: Colors.green) : null,
        );
      },
    );
  }
}
