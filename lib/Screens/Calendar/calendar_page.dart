import 'package:flutter/material.dart';
import 'package:do_it/Constants/app_colors.dart';
import 'package:do_it/CustomWidgets/app_text.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final Color primaryColor = AppColor.primaryColor;
  final Color greenColor = AppColor.secondaryColor;
  final Color backgroundColor = AppColor.backgroundColorMain;

  DateTime currentMonth = DateTime.now();
  DateTime selectedDate = DateTime.now();

  int selectedTab = 2;

  final Map<int, List<Map<String, dynamic>>> events = {
    10: [
      {
        'title': 'Design new Homepage',
        'project': 'Website Redesign',
        'time': '09:00 AM',
        'color': AppColor.primaryColor,
      },
      {
        'title': 'Team Meeting',
        'project': 'Project Name',
        'time': '02:00 PM',
        'color': AppColor.secondaryColor,
      },
    ],
    15: [
      {
        'title': 'Review project',
        'project': 'Website Redesign',
        'time': '11:00 AM',
        'color': AppColor.toDoStatus,
      },
    ],
    20: [
      {
        'title': 'Complete UI Design',
        'project': 'Project Name',
        'time': '10:00 AM',
        'color': AppColor.primaryColor,
      },
    ],
  };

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
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMonthHeader(),
                    const SizedBox(height: 25),
                    _buildCalendar(),
                    const SizedBox(height: 30),
                    _buildEventsHeader(),
                    const SizedBox(height: 18),
                    _buildEventsList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: '${_monthName(currentMonth.month)} ${currentMonth.year}',
          useSize: true,
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: AppColor.intro3,
        ),
        Row(
          children: [
            _monthButton(Icons.chevron_left, () {
              setState(() {
                currentMonth = DateTime(
                  currentMonth.year,
                  currentMonth.month - 1,
                );
              });
            }),
            const SizedBox(width: 10),
            _monthButton(Icons.chevron_right, () {
              setState(() {
                currentMonth = DateTime(
                  currentMonth.year,
                  currentMonth.month + 1,
                );
              });
            }),
          ],
        ),
      ],
    );
  }

  Widget _monthButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColor.white),
        ),
        child: Icon(icon, color: primaryColor),
      ),
    );
  }

  Widget _buildCalendar() {
    final firstDay = DateTime(currentMonth.year, currentMonth.month, 1);

    final daysInMonth = DateTime(
      currentMonth.year,
      currentMonth.month + 1,
      0,
    ).day;

    final startingWeekday = firstDay.weekday % 7;

    final totalCells = ((startingWeekday + daysInMonth) / 7).ceil() * 7;

    const weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 18),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(.10),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColor.white),
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withOpacity(0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: weekdays.map((day) {
              return Expanded(
                child: Center(
                  child: AppText(
                    text: day,
                    useSize: true,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: totalCells,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 3,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final day = index - startingWeekday + 1;

              if (day < 1 || day > daysInMonth) {
                return const SizedBox();
              }

              final date = DateTime(currentMonth.year, currentMonth.month, day);

              final isSelected =
                  date.year == selectedDate.year &&
                  date.month == selectedDate.month &&
                  date.day == selectedDate.day;

              final isToday =
                  date.year == DateTime.now().year &&
                  date.month == DateTime.now().month &&
                  date.day == DateTime.now().day;

              final hasEvents = events.containsKey(day);

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? primaryColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(50),
                    border: isToday && !isSelected
                        ? Border.all(color: greenColor, width: 1.5)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppText(
                        text: '$day',
                        useSize: true,
                        fontSize: 15,
                        fontWeight: isSelected || isToday
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? AppColor.white
                            : const Color(0xFF414141),
                      ),
                      const SizedBox(height: 5),
                      if (hasEvents)
                        Container(
                          height: 5,
                          width: 5,
                          decoration: BoxDecoration(
                            color: isSelected ? greenColor : primaryColor,
                            shape: BoxShape.circle,
                          ),
                        )
                      else
                        const SizedBox(height: 5),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEventsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          text: 'My Schedule',
          useSize: true,
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: AppColor.intro3,
        ),
        AppText(
          text: '${selectedDate.day} ${_monthName(selectedDate.month)}',
          useSize: true,
          fontSize: 14,
          color: primaryColor,
        ),
      ],
    );
  }

  Widget _buildEventsList() {
    final selectedEvents =
        selectedDate.year == currentMonth.year &&
            selectedDate.month == currentMonth.month
        ? events[selectedDate.day] ?? []
        : [];

    if (selectedEvents.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 35),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColor.white),
        ),
        child: Column(
          children: [
            Icon(
              Icons.event_available_outlined,
              size: 42,
              color: AppColor.lightGrey,
            ),
            const SizedBox(height: 10),
            AppText(
              text: 'No tasks scheduled',
              useSize: true,
              color: AppColor.lightGrey,
              fontSize: 15,
            ),
          ],
        ),
      );
    }

    return Column(
      children: selectedEvents.map((event) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColor.white),
          ),
          child: Row(
            children: [
              Container(
                width: 5,
                height: 55,
                decoration: BoxDecoration(
                  color: event['color'],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: event['title'],
                      useSize: true,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF414141),
                    ),
                    const SizedBox(height: 6),
                    AppText(
                      text: event['project'],
                      useSize: true,
                      fontSize: 13,
                      color: AppColor.lightGrey,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: AppColor.lightGrey,
                        ),
                        const SizedBox(width: 5),
                        AppText(
                          text: event['time'],
                          useSize: true,
                          fontSize: 12,
                          color: AppColor.lightGrey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, color: AppColor.darkGray),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showAddTaskDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColor.white,
          title: AppText(text: 'Add Task'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Task name'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: AppText(text: 'Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: AppColor.white,
              ),
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    events.putIfAbsent(selectedDate.day, () => []);
                    events[selectedDate.day]!.add({
                      'title': controller.text.trim(),
                      'project': 'Project Name',
                      'time': '09:00 AM',
                      'color': primaryColor,
                    });
                  });
                  Navigator.pop(context);
                }
              },
              child: AppText(text: 'Add'),
            ),
          ],
        );
      },
    );
  }


  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }
}
