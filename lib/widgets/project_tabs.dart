import 'package:flutter/material.dart';
import '../app_colors.dart';

class ProjectTabs extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  const ProjectTabs({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: controller,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        labelColor: AppColors.orange,
        unselectedLabelColor: Colors.black87,
        indicatorColor: AppColors.orange,
        indicatorWeight: 2.5,
        tabs: const [
          Tab(text: 'Project'),
          Tab(text: 'Saved'),
          Tab(text: 'Shared'),
          Tab(text: 'Achievement'),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(48);
}
