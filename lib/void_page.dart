import 'package:flutter/material.dart';

class VoidPage extends StatelessWidget {
  const VoidPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> cardsList = [];
    for (int i = 0; i < 3; i++) {
      Card(child: Padding(padding: EdgeInsets.all(8), child: Text('040')));
    }

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 20),
        child: Column(children: cardsList),
      ),
    );
  }
}
