import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/project_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/project_tabs.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> with TickerProviderStateMixin {
  int bottomIndex = 1; // default to Portfolio
  late TabController tabController;
  final TextEditingController searchCtrl = TextEditingController();
  String query = '';

  final List<_Project> all = const [
    _Project('assets/images/p1.png', 'Kemampuan Merangkum Tulisan', 'BAHASA SUNDA', 'Al-Baiqi Samaan'),
    _Project('assets/images/p2.png', 'Kemampuan Merangkum Tulisan', 'BAHASA SUNDA', 'Al-Baiqi Samaan'),
    _Project('assets/images/p3.png', 'Kemampuan Merangkum Tulisan', 'BAHASA SUNDA', 'Al-Baiqi Samaan'),
    _Project('assets/images/p4.png', 'Kemampuan Merangkum Tulisan', 'BAHASA SUNDA', 'Al-Baiqi Samaan'),
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    PreferredSizeWidget? bottom;
    List<Widget> actions = const [];
    String title = '';

    if (bottomIndex == 1) {
      title = 'Portfolio';
      actions = const [
        SizedBox(width: 8),
        Icon(Icons.notifications_none_rounded, color: Colors.black87),
        SizedBox(width: 12),
        Icon(Icons.shopping_bag_outlined, color: Colors.black87),
        SizedBox(width: 12),
        Icon(Icons.favorite_border_rounded, color: Colors.black87),
        SizedBox(width: 12),
      ];
      bottom = ProjectTabs(controller: tabController);
    } else if (bottomIndex == 0) {
      title = 'Instruction';
    } else if (bottomIndex == 2) {
      title = 'Input';
    } else {
      title = 'Profile';
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.white,
        elevation: 0.4,
        title: Text(title, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700)),
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: actions,
        bottom: bottom,
      ),
      body: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (context, _) {
          return IndexedStack(
            index: bottomIndex,
            children: [
              const InstructionsPage(),
              _portfolioBody(),
              const _EmptyCenter(text: 'Input – (Empty Container)'),
              const _EmptyCenter(text: 'Profile – (Empty Container)'),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: bottomIndex,
        onTap: (i) => setState(() => bottomIndex = i),
      ),
      backgroundColor: AppColors.greyBg,
    );
  }

  Widget _portfolioBody() {
    final filtered = all.where((p) => p.title.toLowerCase().contains(query.toLowerCase())).toList();

    return TabBarView(
      controller: tabController,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            children: [
              SearchBarRow(
                controller: searchCtrl,
                onChanged: (v) => setState(() => query = v),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: ListView.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12.h),
                  itemBuilder: (_, i) {
                    final p = filtered[i];
                    return ProjectCard(
                      imagePath: p.image,
                      title: p.title,
                      language: p.language,
                      author: p.author,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        const _EmptyCenter(text: 'Saved – (Empty Container)'),
        const _EmptyCenter(text: 'Shared – (Empty Container)'),
        const _EmptyCenter(text: 'Achievement – (Empty Container)'),
      ],
    );
  }
}

class _EmptyCenter extends StatelessWidget {
  final String text;
  const _EmptyCenter({required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(text));
  }
}

class InstructionsPage extends StatelessWidget {
  const InstructionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Instruction:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textDark)),
            SizedBox(height: 12),
            _Bullet('Create the page provided in design'),
            _Bullet('Use flutter_screenutil for responsive fonts & spacing'),
            _Bullet('Use the colors provided in Figma'),
            _Bullet('Match the UI as close as possible'),
            _Bullet('Portfolio page should be scrollable'),
            _Bullet('Filter button is just for appearance'),
            _Bullet('Use static data for cards'),
            _Bullet('Bottom nav bar should match Figma'),
            _Bullet('On nav tap, icon & label turn orange and top indicator moves'),
            _Bullet('Tabs: home, input, profile = empty containers'),
            _Bullet('Tabs: saved, shared, achievement = empty containers'),
            _Bullet('Use SVG icons from Figma (assets/icons)'),
            _Bullet('Search filters cards by title text'),
            _Bullet('Don’t use GoogleFonts; add local fonts in assets/fonts'),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String t;
  const _Bullet(this.t, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(t, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

class _Project {
  final String image, title, language, author;
  const _Project(this.image, this.title, this.language, this.author);
}
