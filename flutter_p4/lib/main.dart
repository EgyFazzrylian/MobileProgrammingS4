import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:flutter_p4/page/beranda_page.dart';
import 'package:flutter_p4/page/profile_page.dart';
import 'package:flutter_p4/page/form_page.dart';
import 'package:flutter_p4/models/user_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  UserProfile? userProfile;

  late final List<Widget> _page;

  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    _page = [
      const BerandaPage(),
      ProfilePage(userProfile: userProfile),
      FormPage(onProfileUpdated: _updateUserProfile),
    ];
  }

  void _updateUserProfile(UserProfile profile) {
    setState(() {
      userProfile = profile;
      _page[1] = ProfilePage(userProfile: userProfile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          margin: const EdgeInsets.symmetric(horizontal: 200, vertical: 5),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Beranda"),
              selectedColor: Colors.blue,
            ),

            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.blue,
            ),

            SalomonBottomBarItem(
              icon: Icon(Icons.add),
              title: Text("Form"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
