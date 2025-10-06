import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    List<Widget> cardsList = [];
    for (int i = 0; i < 3; i++) {
      cardsList.add(Card(child: Text('analytics')));
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 26, left: 30, right: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(60),
                  ),
                ),
                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Angelina Jackson',
                      style: TextStyle(
                        color: Color.fromARGB(255, 89, 80, 133),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Analyzer',
                      style: TextStyle(
                        color: Color.fromARGB(255, 89, 80, 133),
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Change profile',
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Color.fromARGB(255, 89, 80, 133),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'Strong side:',
              style: TextStyle(
                color: Color.fromARGB(255, 89, 80, 133),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(children: cardsList,)
          ],
        ),
      ),
    );
  }
}
