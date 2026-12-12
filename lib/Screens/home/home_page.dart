import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:do_it/Constants/app_colors.dart';
import 'package:do_it/CustomWidgets/app_text.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  String selectedFilter = 'All';

  final Color primaryColor = AppColor.primaryColor;
  final Color secondaryColor = AppColor.secondaryColor;
  final Color backgroundColor = AppColor.backgroundColorMain;

  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Design new Homepage',
      'project': 'Project Name',
      'priority': 'Hard',
      'date': 'Today',
      'done': false,
      'color': AppColor.failure,
    },
    {
      'title': 'Design new Homepage',
      'project': 'Project Name',
      'priority': 'Low',
      'date': 'Tomorrow',
      'done': false,
      'color': AppColor.success,
    },
    {
      'title': 'Design new Homepage',
      'project': 'Project Name',
      'priority': 'Done',
      'date': 'Today',
      'done': true,
      'color': AppColor.success,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 38),
                    _buildProjectOverview(),
                    const SizedBox(height: 35),
                    _buildTasksHeader(),
                    const SizedBox(height: 22),
                    _buildFilters(),
                    const SizedBox(height: 22),
                    _buildTasksList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  AppText(
                    text: 'Hello, Danah!',
                    fontSize: 25,
                    useSize: true,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF414141),
                  ),
                  SizedBox(width: 8),
                  Text('👋', style: TextStyle(fontSize: 25)),
                ],
              ),
              const SizedBox(height: 3),
              AppText(
                text: 'Lets make productive day.',
                useSize: true,
                fontSize: 16,
                color: primaryColor,
              ),
            ],
          ),
        ),
        Container(
          height: 49,
          width: 49,
          decoration: BoxDecoration(
            color: secondaryColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.12),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_none,
              color: AppColor.white,
              size: 27,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectOverview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 18, 15, 22),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F5EF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: 'Project Overview',
            useSize: true,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColor.intro3,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 5,
                child: SizedBox(
                  height: 165,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomPaint(
                        size: const Size(170, 170),
                        painter: DonutChartPainter(),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 5,
                        children: [
                          AppText(
                            text: '8',
                            useSize: true,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColor.intro3,
                          ),
                          AppText(
                            text: 'Total \n Projects',
                            useSize: true,
                            textAlign: TextAlign.center,
                            fontSize: 12,
                            color: AppColor.intro3,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _legendItem(AppColor.primaryColor, 'In Progress'),
                    const SizedBox(height: 20),
                    _legendItem(AppColor.highPriority, 'Overdue'),
                    const SizedBox(height: 20),
                    _legendItem(AppColor.lightGrey, 'Not started'),
                    const SizedBox(height: 20),
                    _legendItem(AppColor.secondaryColor, 'Completed'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String title) {
    return Row(
      children: [
        Container(
          height: 12,
          width: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Flexible(child: AppText(text: title)),
      ],
    );
  }

  Widget _buildTasksHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: 'My Tasks',
          useSize: true,
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xFF294466),
        ),
        TextButton(
          onPressed: () {},
          child: AppText(
            text: 'View All →',
            useSize: true,
            color: primaryColor,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    final filters = ['All', 'Today', 'This week'];

    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFE2E1D9),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedFilter = filter;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: AppText(
                  text: filter,
                  useSize: true,
                  fontSize: 16,
                  color: isSelected ? AppColor.white : AppColor.black,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTasksList() {
    final filteredTasks = tasks.where((task) {
      if (selectedFilter == 'Today') {
        return task['date'] == 'Today';
      }
      if (selectedFilter == 'This week') {
        return true;
      }
      return true;
    }).toList();

    return Column(
      children: filteredTasks.map((task) {
        final originalIndex = tasks.indexOf(task);
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildTaskCard(task, originalIndex),
        );
      }).toList(),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task, int index) {
    final bool isDone = task['done'];

    return Container(
      height: 82,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFF1F3E6) : AppColor.white,
        border: Border.all(color: const Color(0xFFE1E1DD)),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                tasks[index]['done'] = !tasks[index]['done'];
                tasks[index]['priority'] = tasks[index]['done']
                    ? 'Done'
                    : 'Low';
              });
            },
            child: Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? secondaryColor : Colors.transparent,
                border: Border.all(
                  color: isDone ? secondaryColor : const Color(0xFF555555),
                  width: 1.3,
                ),
              ),
              child: isDone
                  ? Icon(Icons.check, size: 19, color: AppColor.white)
                  : null,
            ),
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: task['title'],
                  maxLines: 1,
                  useSize: true,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF414141),
                  decoration: isDone ? TextDecoration.lineThrough : null,
                ),
                const SizedBox(height: 8),
                AppText(
                  text: task['project'],
                  useSize: true,
                  fontSize: 12,
                  color: Colors.grey.shade500,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: task['priority'] == 'Hard'
                      ? AppColor.failure
                      : AppColor.success,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: AppText(
                  text: task['priority'],
                  useSize: true,
                  fontSize: 10,
                  color: task['priority'] == 'Hard'
                      ? AppColor.highPriority
                      : AppColor.doneStatus,
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 13,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 5),
                  AppText(
                    text: task['date'],
                    useSize: true,
                    fontSize: 12,
                    color: AppColor.lightGrey,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 8),
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.more_horiz,
              size: 25,
              color: Color(0xFF444444),
            ),
            onSelected: (value) {
              if (value == 'delete') {
                setState(() {
                  tasks.removeAt(index);
                });
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'delete',
                child: AppText(text: 'Delete'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomAppBar(
      height: 75,
      color: AppColor.white,
      elevation: 10,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      padding: EdgeInsets.zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_outlined, 'Home', 0),
          _navItem(Icons.description_outlined, 'Projects', 1),
          const SizedBox(width: 55),
          _navItem(Icons.calendar_month_outlined, 'Calendar', 2),
          _navItem(Icons.person_outline, 'Profile', 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String title, int index) {
    final isSelected = selectedTab == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 27,
              color: isSelected ? primaryColor : AppColor.black,
            ),
            const SizedBox(height: 3),
            AppText(
              text: title,
              useSize: true,
              fontSize: 12,
              color: isSelected ? primaryColor : AppColor.black,
            ),
          ],
        ),
      ),
    );
  }
}

class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.32;
    final strokeWidth = size.width * 0.17;

    final values = [37.5, 12.5, 25.0, 25.0];

    final colors = [
      AppColor.primaryColor,
      AppColor.highPriority,
      AppColor.lightGrey,
      AppColor.secondaryColor,
    ];

    double startAngle = -math.pi / 2;

    for (int i = 0; i < values.length; i++) {
      final sweepAngle = (values[i] / 100) * 2 * math.pi;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle - 0.035,
        false,
        paint,
      );

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant DonutChartPainter oldDelegate) => false;
}
