import 'package:flutter/material.dart';
import 'package:whatsapp_like/models/navigation_page.dart';
import 'package:whatsapp_like/screens/home_page.dart';
import 'package:whatsapp_like/widgets/custom_app_bar.dart';
import 'package:whatsapp_like/widgets/custom_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _indexSelected = 0;

  // State Management
  int _notification = 3;
  bool _searchMode = false;

  late PageController _pageController;

  // App Pages
  final List<NavigationPage> _pages = [
    NavigationPage(
      titre: 'Discussion',
      icon: Icons.home_outlined,
      iconActive: Icons.home,
      appBarType: AppBarType.withSearchBar,
    ),
    NavigationPage(
      titre: 'Actus',
      icon: Icons.comment_outlined,
      iconActive: Icons.comment,
      appBarType: AppBarType.withSearchIcon
    ),
    NavigationPage(
      titre: 'Community',
      icon: Icons.person_outline,
      iconActive: Icons.person
    ),
    NavigationPage(
      titre: 'Calls',
      icon: Icons.call_outlined,
      iconActive: Icons.call,
      appBarType: AppBarType.withSearchIcon
    ),
  ];

  final List<Widget> _pageWidget = [
    HomePage(),
    const Center(child: Text('Actus Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Community Page', style: TextStyle(fontSize: 24))),
    const Center(child: Text('Calls Page', style: TextStyle(fontSize: 24))),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _indexSelected);
  }

  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }

  // Change page function
  void _changePage(int index) {
    _pageController.jumpToPage(index);
  }

  

  @override
  Widget build(BuildContext context) {
    final currentPage = _pages[_indexSelected];

    return Scaffold(

      // Custom AppBar
      appBar: customAppBar(currentPage, _searchMode),

      // Body
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => {
          setState(() {
            _indexSelected = index;
            _searchMode = false;
          })
        },
        children: _pageWidget,
      ),

      // Custom BottomNavBar
      bottomNavigationBar: customBottomNavBar(
        pages: _pages,
        currentIndex: _indexSelected,
        onTap: _changePage,
        notificationCount: _notification
      ),
    );
  }
}