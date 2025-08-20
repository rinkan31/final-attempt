import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/app_text_styles.dart';

abstract class BaseNavBar extends StatefulWidget {
  final List<Widget> pages;
  final List<BottomNavigationBarItem> items;

  const BaseNavBar({
    super.key,
    required this.pages,
    required this.items,
  });
}

abstract class BaseNavBarState<T extends BaseNavBar> extends State<T> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: widget.pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: AppTextStyles.bodyText,
        unselectedLabelStyle: AppTextStyles.caption,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: widget.items,
      ),
    );
  }
}
