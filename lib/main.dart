import 'package:flutter/material.dart';

void main() {
  runApp(const FreelanceFlowApp());
}

const Color primaryBlue = Color(0xFF5B5FEF);
const Color darkText = Color(0xFF202442);
const Color pageBackground = Color(0xFFF6F7FC);

class FreelanceFlowApp extends StatelessWidget {
  const FreelanceFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FreelanceFlow',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBackground,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue),
      ),
      home: const HomePage(),
    );
  }
}

class TaskItem {
  final String title;
  final String priority;
  bool completed;

  TaskItem({
    required this.title,
    required this.priority,
    this.completed = false,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TaskItem> tasks = [
    TaskItem(title: 'Design client dashboard', priority: 'High'),
    TaskItem(title: 'Send project proposal', priority: 'Medium'),
    TaskItem(title: 'Review project feedback', priority: 'Low'),
  ];

  int selectedTab = 0;

  int get completedTasks => tasks.where((task) => task.completed).length;

  Future<void> addTask() async {
    final titleController = TextEditingController();
    String priority = 'Medium';

    final result = await showDialog<TaskItem>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Add New Task',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleController,
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: 'Task name',
                      hintText: 'e.g. Complete client report',
                      prefixIcon: const Icon(Icons.edit_note),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  DropdownButtonFormField<String>(
                    value: priority,
                    decoration: InputDecoration(
                      labelText: 'Priority',
                      prefixIcon: const Icon(Icons.flag_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    items: ['Low', 'Medium', 'High'].map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() => priority = value);
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    final title = titleController.text.trim();

                    if (title.isEmpty) return;

                    Navigator.pop(
                      dialogContext,
                      TaskItem(title: title, priority: priority),
                    );
                  },
                  child: const Text('Save Task'),
                ),
              ],
            );
          },
        );
      },
    );

    titleController.dispose();

    if (result != null) {
      setState(() => tasks.insert(0, result));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task added successfully!')),
        );
      }
    }
  }

  Color priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return const Color(0xFFE65353);
      case 'Medium':
        return const Color(0xFFE89B28);
      default:
        return const Color(0xFF269D80);
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedTab,
          children: [
            buildHome(),
            buildPlaceholder('Projects', Icons.folder_open_rounded),
            buildPlaceholder('My Tasks', Icons.check_circle_outline),
            buildPlaceholder('Invoices', Icons.receipt_long_rounded),
            buildPlaceholder('My Profile', Icons.person_outline_rounded),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE8E8FF),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.task_alt_outlined),
            selectedIcon: Icon(Icons.task_alt),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Invoices',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget buildHome() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        // Header
        Row(
          children: [
            Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7778FF), Color(0xFF4B4BD8)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: Colors.white,
                size: 29,
              ),
            ),
            const SizedBox(width: 11),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FreelanceFlow',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: darkText,
                    ),
                  ),
                  Text(
                    'YOUR WORKSPACE',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.5,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => showMessage('You are all caught up!'),
              icon: const Icon(Icons.notifications_none_rounded),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                fixedSize: const Size(46, 46),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 22,
              backgroundColor: const Color(0xFFE3E4FF),
              child: const Text(
                'A',
                style: TextStyle(
                  color: primaryBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 25),

        // Welcome banner
        Container(
          padding: const EdgeInsets.all(23),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF696BFA), Color(0xFF4547C8)],
            ),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: primaryBlue.withOpacity(0.22),
                blurRadius: 20,
                offset: const Offset(0, 9),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '✦  YOUR DAILY OVERVIEW',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Make today\ncount!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 31,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Stay focused, manage your work,\nand grow your freelance business.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.85),
                  height: 1.5,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 17,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${tasks.length - completedTasks} tasks remaining',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: addTask,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryBlue,
                    ),
                    child: const Text('+ Add Task'),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 27),

        // Statistics
        sectionHeading('Your Overview', 'This month'),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            statCard(
              title: 'Total Clients',
              value: '12',
              subtitle: '+2 this month',
              icon: Icons.people_alt_outlined,
              color: const Color(0xFF5B5FEF),
              background: const Color(0xFFECEEFF),
            ),
            statCard(
              title: 'Active Projects',
              value: '08',
              subtitle: '3 due this week',
              icon: Icons.folder_open_rounded,
              color: const Color(0xFF269D80),
              background: const Color(0xFFE3F7F0),
            ),
            statCard(
              title: 'My Tasks',
              value: '${tasks.length}',
              subtitle: '$completedTasks completed',
              icon: Icons.task_alt_rounded,
              color: const Color(0xFFE89B28),
              background: const Color(0xFFFFF1D9),
            ),
            statCard(
              title: 'Monthly Income',
              value: '\$1,250',
              subtitle: 'Demo earnings',
              icon: Icons.account_balance_wallet_outlined,
              color: const Color(0xFF9B59B6),
              background: const Color(0xFFF3E7FA),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // Project progress
        sectionHeading('Project Progress', 'View all'),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECEEFF),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.web_rounded,
                      color: primaryBlue,
                      size: 27,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Website Redesign',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: darkText,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Client: Creative Studio',
                          style: TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    '68%',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: primaryBlue,
                      fontSize: 21,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const LinearProgressIndicator(
                  value: 0.68,
                  minHeight: 9,
                  backgroundColor: Color(0xFFECEEFF),
                  valueColor: AlwaysStoppedAnimation(primaryBlue),
                ),
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 13, color: Colors.grey),
                  SizedBox(width: 6),
                  Text(
                    'Due Nov 15',
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  Spacer(),
                  Text(
                    '17 of 25 tasks',
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        // Task list
        sectionHeading('My Tasks', 'Today'),
        const SizedBox(height: 14),

        if (tasks.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text('No tasks yet. Add your first task!'),
            ),
          )
        else
          ...tasks.asMap().entries.map((entry) {
            final index = entry.key;
            final task = entry.value;

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 13,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: task.completed,
                    activeColor: primaryBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    onChanged: (value) {
                      setState(() => task.completed = value ?? false);
                    },
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: TextStyle(
                            color: darkText,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: priorityColor(task.priority).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            task.priority,
                            style: TextStyle(
                              color: priorityColor(task.priority),
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'delete') {
                        setState(() => tasks.removeAt(index));
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete task'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),

        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: addTask,
          icon: const Icon(Icons.add),
          label: const Text('Add Another Task'),
          style: OutlinedButton.styleFrom(
            foregroundColor: primaryBlue,
            minimumSize: const Size(double.infinity, 48),
            side: const BorderSide(color: Color(0xFFD9DAFF)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),

        const SizedBox(height: 20),

        const Center(
          child: Text(
            'FreelanceFlow  •  Work smarter, grow faster',
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget sectionHeading(String title, String action) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: darkText,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: primaryBlue,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget statCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color background,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              Icon(Icons.trending_up, color: color, size: 17),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: darkText,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                title,
                style: const TextStyle(color: darkText, fontSize: 11),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(color: color, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildPlaceholder(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 60, color: primaryBlue),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'We will build this section next!',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => setState(() => selectedTab = 0),
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}