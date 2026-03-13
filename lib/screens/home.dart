import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:todo/screens/mine.dart';
import 'tasks_screen.dart';

import 'add_task_sheet.dart';
import 'calendar.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home>  with SingleTickerProviderStateMixin {
  int _tabIndex = 1;
  int get tabIndex => _tabIndex;
  set tabIndex(int v) {
    _tabIndex = v;
    setState(() {});
  }

  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: _tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CircleNavBar(
        activeIcons: const [
          Icon(Icons.checklist_rtl, color: Colors.white),
          Icon(Icons.calendar_month_outlined, color: Colors.white),
          Icon(Icons.tag_faces_sharp, color: Colors.white),
        ],
        inactiveIcons: const [
          Text("Tasks"),
          Text("Calendar"),
          Text("Mine"),
        ],
        color: Colors.green.shade400,
        height: 60,
        circleWidth: 60,
        activeIndex: tabIndex,
        onTap: (index) {
          tabIndex = index;
          pageController.animateToPage(
            tabIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        },
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        cornerRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(24),
          bottomLeft: Radius.circular(24),
        ),
        shadowColor: Colors.grey,
        elevation: 10,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (v) {
          tabIndex = v;
        },
        children: [
          Task(onNavigate: (index) {
            tabIndex = index;
            pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
            );
          }),
          Calendar(),
          Mine()
        ],
      ),
      floatingActionButton:  (tabIndex==0||tabIndex==1)
          ?FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const AddTaskSheet(),
          );
        },
        elevation: 10,
        child: const Icon(Icons.add),
      ):null,

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
