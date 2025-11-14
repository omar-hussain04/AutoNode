import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:autonode_1/pages/home_page.dart';
import 'package:autonode_1/pages/experts.dart';
import 'package:autonode_1/pages/job_board.dart';
import 'package:autonode_1/pages/chats.dart';

@NowaGenerated({'auto-width': 393.0, 'auto-height': 808.0})
class MainNavWithPost extends StatefulWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MainNavWithPost({super.key});

  @override
  State<MainNavWithPost> createState() {
    return _MainNavWithPostState();
  }
}

@NowaGenerated()
class _MainNavWithPostState extends State<MainNavWithPost> {
  void _onNavItemTapped(BuildContext context, int index) {
    if (index == widget.currentIndex) {
      return;
    }
    Widget destination;
    switch (index) {
      case 0:
        destination = const HomePage();
        break;
      case 1:
        destination = const Experts();
        break;
      case 2:
        destination = const JobBoard();
        break;
      case 3:
        destination = const Chats();
        break;
      default:
        return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [],
    );
  }
}
