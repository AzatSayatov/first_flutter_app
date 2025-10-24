import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LearnFlutterPage extends StatefulWidget {
  const LearnFlutterPage({super.key});

  @override
  State<LearnFlutterPage> createState() => _LearnFlutterPageState();
}

class _LearnFlutterPageState extends State<LearnFlutterPage> {
  int currentPage = 0;
  bool isSwitch = false;
  bool? isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Learn Flutter"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("images/bmw.jpeg"),
            Divider(),
            Container(
              margin: EdgeInsets.all(10.0),
              padding: EdgeInsets.all(10.0),
              color: Colors.blueGrey,
              width: double.infinity,
              child: Center(
                child: Text(
                  "This is a text widget",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                debugPrint("Elevated Button");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isSwitch ? Colors.blue : Colors.green,
              ),
              child: Text(
                "Elevated Button",
                style: TextStyle(color: Colors.white),
              ),
            ),
            OutlinedButton(
              onPressed: () {
                debugPrint("OutlinedButton Button");
              },
              style: OutlinedButton.styleFrom(backgroundColor: Colors.green),
              child: Text(
                "OutlinedButton Button",
                style: TextStyle(color: Colors.white),
              ),
            ),
            GestureDetector(
              onTap: () {
                debugPrint("Row clicked");
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.local_fire_department_rounded, color: Colors.blue),
                  Text("Row widget"),
                  Icon(Icons.local_fire_department_rounded, color: Colors.blue),
                ],
              ),
            ),
            Switch(
              value: isSwitch,
              onChanged: (bool newBool) {
                setState(() {
                  isSwitch = newBool;
                });
              },
            ),
            Checkbox(
              value: isChecked,
              onChanged: (bool? newBool) {
                setState(() {
                  isChecked = newBool;
                });
              },
            ),
            Image.network(
              "https://www.ar-cars.cz/cache/images/project/010/10003/1920x1094-exact/default/73/30773-bmw-m5-m5-competition-0.jpeg",
            ),
            Image.network(
              "https://cdn.mos.cms.futurecdn.net/Drifb4WGUoCj2gVUo2BQnG.jpg",
            ),
            Image.network(
              "https://i.pinimg.com/736x/63/3f/bf/633fbf403d7532c3e644ddb2fdff025a.jpg",
            ),
          ],
        ),
      ),
    );
  }
}
