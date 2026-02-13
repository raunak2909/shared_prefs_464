import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  var nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  hintText: "Enter your name here..",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21)
                  )
                ),
              ),
              SizedBox(
                height: 11,
              ),
              ElevatedButton(onPressed: () async {
                ///save data to prefs
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.setString("name", nameController.text);
              }, child: Text('Save'))
            ],
          ),
        ),
      ),
    );
  }
}
