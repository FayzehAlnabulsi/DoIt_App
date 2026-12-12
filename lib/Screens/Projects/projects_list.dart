import 'package:flutter/material.dart';
import 'package:do_it/Constants/app_colors.dart';
import 'package:do_it/CustomWidgets/app_text.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  int selectedFilter = 0;
  int selectedNav = 1;

  final List<Map<String, dynamic>> projects = [
    {
      'name': 'Website Redesign',
      'description': 'Brief description of the project',
      'status': 'In Progress',
      'color': const Color(0xFFFFE9DC),
      'textColor': AppColor.inProgressStatus,
    },
    {
      'name': 'Project Name',
      'description': 'Brief description of the project',
      'status': 'To Do',
      'color': const Color(0xFFE8DDFB),
      'textColor': AppColor.toDoStatus,
    },
  ];

  Color primaryBlue = AppColor.primaryColor;

  void addProject() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: AppText(text: 'New Project'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Project name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: AppText(text: 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  projects.add({
                    'name': controller.text.trim(),
                    'description': 'Brief description of the project',
                    'status': 'To Do',
                    'color': const Color(0xFFE8DDFB),
                    'textColor': AppColor.toDoStatus,
                  });
                });
              }
              Navigator.pop(context);
            },
            child: AppText(text: 'Add'),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> get filteredProjects {
    if (selectedFilter == 1) {
      return projects.where((p) => p['status'] != 'Completed').toList();
    }
    if (selectedFilter == 2) {
      return projects.where((p) => p['status'] == 'Completed').toList();
    }
    return projects;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColorMain,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // HEADER
            Container(
              color: AppColor.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // FILTER TABS
                  Row(
                    children: [
                      filterButton('All', 0),
                      const SizedBox(width: 10),
                      filterButton('Active', 1),
                      const SizedBox(width: 10),
                      filterButton('Completed', 2),
                    ],
                  ),
                ],
              ),
            ),

            Divider(height: 1, color: AppColor.lightGrey.withOpacity(.50)),

            // PROJECT LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: filteredProjects.length,
                itemBuilder: (context, index) {
                  return projectCard(filteredProjects[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FILTER BUTTON
  Widget filterButton(String title, int index) {
    bool selected = selectedFilter == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedFilter = index;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? primaryBlue : const Color(0xFFD9D9D2),
            borderRadius: BorderRadius.circular(30),
          ),
          child: AppText(
            text: title,
            useSize: true,
            fontSize: 15,
            color: selected ? AppColor.white : const Color(0xFF41413D),
          ),
        ),
      ),
    );
  }

  // PROJECT CARD
  Widget projectCard(Map<String, dynamic> project) {
    return Container(
      height: 153,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(27),
        border: Border.all(color: const Color(0xFFDCDCD5), width: 1.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: AppText(
                  text: project['name'],
                  useSize: true,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColor.intro3,
                ),
              ),

              statusBadge(project),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                text: project['description'],
                useSize: true,
                fontSize: 14,
                color: AppColor.brownGrey,
              ),

              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.more_vert,
                  color: Color(0xFF999985),
                  size: 25,
                ),
                onSelected: (value) {
                  if (value == 'delete') {
                    setState(() {
                      projects.remove(project);
                    });
                  } else if (value == 'complete') {
                    setState(() {
                      project['status'] = 'Completed';
                      project['color'] = AppColor.white;
                      project['textColor'] = AppColor.doneStatus;
                    });
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'complete',
                    child: AppText(text: 'Mark Completed'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: AppText(text: 'Delete Project'),
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          // TEAM MEMBERS
          Row(
            children: [
              memberAvatar('F', AppColor.toDoStatus),
              const SizedBox(width: 6),
              memberAvatar('S', AppColor.doneStatus),
              const SizedBox(width: 6),
              memberAvatar('D', AppColor.intro3),
            ],
          ),
        ],
      ),
    );
  }

  // STATUS BADGE
  Widget statusBadge(Map<String, dynamic> project) {
    return Container(
      width: 97,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: project['color'],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: project['textColor'], width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.circle, size: 6, color: project['textColor']),
          const SizedBox(width: 4),
          AppText(
            text: project['status'],
            useSize: true,
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: project['textColor'],
          ),
        ],
      ),
    );
  }

  // TEAM AVATAR
  Widget memberAvatar(String letter, Color color) {
    return CircleAvatar(
      radius: 13.5,
      backgroundColor: color,
      child: AppText(
        text: letter,
        useSize: true,
        color: AppColor.white,
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // BOTTOM NAVIGATION ITEM
  Widget navItem(IconData icon, String title, int index) {
    bool selected = selectedNav == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedNav = index;
        });
      },
      child: SizedBox(
        width: 65,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 31,
              color: selected ? primaryBlue : const Color(0xFF494943),
            ),
            const SizedBox(height: 2),
            AppText(
              text: title,
              useSize: true,
              fontSize: 14,
              color: selected ? primaryBlue : const Color(0xFF494943),
            ),
          ],
        ),
      ),
    );
  }
}
