import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_prefs_464/home_page.dart';

class SplashPage extends StatefulWidget {
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  String? name;

  @override
  void initState() {
    super.initState();
    ///get data from prefs
    getDataFromPrefs();
    Timer(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          name!=null ? 'Hi, $name' : 'Welcome, Guest',
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void getDataFromPrefs() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    name = prefs.getString("name");
    setState(() {

    });
  }
}
