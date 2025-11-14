import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/pages/home_page.dart';
import 'package:autonode_1/pages/experts.dart';
import 'package:autonode_1/pages/job_board.dart';
import 'package:autonode_1/pages/project_shop.dart';
import 'package:autonode_1/pages/chats.dart';
import 'package:autonode_1/components/main_nav_5_tab.dart';

@NowaGenerated({'auto-width': 393.0, 'auto-height': 882.0})
class NavBarPage extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const NavBarPage({super.key});

  @override
  State<NavBarPage> createState() {
    return _NavBarPageState();
  }
}

@NowaGenerated()
class _NavBarPageState extends State<NavBarPage> {
  int currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget currentPage;
    switch (currentTabIndex) {
      case 0:
        currentPage = const HomePage();
        break;
      case 1:
        currentPage = const Experts();
        break;
      case 2:
        currentPage = const JobBoard();
        break;
      case 3:
        currentPage = const ProjectShop();
        break;
      case 4:
        currentPage = const Chats();
        break;
      default:
        currentPage = const HomePage();
    }
    return Scaffold(
      body: currentPage,
      bottomNavigationBar: Main_Nav_5_Tab(
        currentIndex: currentTabIndex,
        onTap: (index) {
          setState(() {
            currentTabIndex = index;
          });
        },
      ),
    );
  }
}
