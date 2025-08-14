import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:recycleapp1/pages/event_page.dart';
import 'package:recycleapp1/pages/history.dart';
import 'package:recycleapp1/pages/map_page.dart';
import 'package:recycleapp1/pages/w_history.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
 late List<Widget> pages;

  late History HomePage;
  late WHistory WHomePage;
  late MapPage mapPage;
  late EventPage eventPage;
  //late ProfilePage profilePage;

  int currentTabIndex = 0;

  @override
  void initState() {
    HomePage = History();
    WHomePage=WHistory();
    mapPage=MapPage();
    eventPage=EventPage();
    //profilePage = ProfilePage();

    pages = [HomePage,WHomePage,mapPage,eventPage/*,profilePage*/ ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
          height: 70,
          backgroundColor: Colors.transparent,
          color: Colors.black,
          animationDuration: Duration(milliseconds: 500),
          onTap: (int index) {
            setState(() {
              currentTabIndex = index;
            });
          },
          items: [
            Icon(
              Icons.home,
              color: Colors.white,
              size: 30.0,
            ),
            Icon(Icons.water, color: Colors.white, size: 30.0),
            Icon(Icons.location_on, color: Colors.white, size: 30.0),
            //Icon(Icons.event, color: Colors.white, size: 30.0),
            Icon(Icons.list_alt, color: Colors.white, size: 30.0)//,
            //Icon(Icons.person, color: Colors.white, size: 30.0)
          ]),
      body: pages[currentTabIndex],
    );
  }
}
