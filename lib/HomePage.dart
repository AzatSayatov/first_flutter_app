import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/LearnFlutterPage.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (BuildContext context) {
            return LearnFlutterPage();
          }));
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        child: Text("Learn Flutter"),
      ),
    );
  }
}
