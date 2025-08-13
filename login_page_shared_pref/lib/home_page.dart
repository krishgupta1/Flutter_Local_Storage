import 'package:flutter/material.dart';
import 'package:login_page_shared_pref/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  void logout(BuildContext context) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setBool("isLogin", false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HomePage")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Home Page Screen"),
          Center(
            child: ElevatedButton(
              onPressed: () {
                logout(context);
              },
              child: Text("Logout"),
            ),
          ),
        ],
      ),
    );
  }
}
