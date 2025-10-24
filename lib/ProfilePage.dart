
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/LearnFlutterPage.dart';
const int itemCount = 20;

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
          title: Text("Item ${(index + 1)}"),
          leading: Icon(Icons.person),
          trailing: Icon(Icons.sell_outlined),
          onTap: (){
            debugPrint("Item ${(index + 1)} clicked");
          },
        );
    },);
  }
}