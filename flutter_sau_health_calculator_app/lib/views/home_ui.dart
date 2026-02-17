import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'bmi_ui.dart';
import 'bmr_ui.dart';
import 'about_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int barItemIndex = 1;

  Widget _homeContent() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.white,
      child: SizedBox.shrink(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [BmiUi(), _homeContent(), BmrUi()];

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
          'Body Health Calculator',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: pages[barItemIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (paramValue) {
          // If user taps Home while already on Home -> open About page
          if (paramValue == 1 && barItemIndex == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AboutUi()),
            );
            return;
          }

          setState(() {
            barItemIndex = paramValue;
          });
        },
        currentIndex: barItemIndex,
        selectedItemColor: Colors.deepOrange,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_weight),
            label: 'BMI',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.heartCircleBolt),
            label: 'BMR',
          ),
        ],
      ),
    );
  }
}
