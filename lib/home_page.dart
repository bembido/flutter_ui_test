import 'package:eight_app/components/cards.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      'News',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w300,
                        color: Color.fromARGB(255, 9, 20, 141),
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CardItem(
                          colors: [
                            Color.fromARGB(255, 37, 25, 107),
                            Color.fromARGB(255, 217, 148, 167),
                          ],
                        ),
                        CardItem(
                          colors: [
                            Color.fromARGB(255, 37, 25, 107),
                            Color.fromARGB(255, 148, 217, 180),
                          ],
                        ),
                        CardItem(
                          colors: [
                            Color.fromARGB(255, 37, 25, 107),
                            Color.fromARGB(255, 116, 151, 239),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Tasks:',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w300,
                      color: Color.fromARGB(255, 9, 20, 141),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CardItem2(
                          color: Color.fromARGB(255, 246, 245, 251),
                          text: 'Daily astromeditation',
                          integer: '3',
                        ),
                        CardItem2(
                          color: Color.fromARGB(255, 255, 244, 244),
                          text: 'Daily sleep astromeditaion',
                          integer: '1',
                        ),
                        CardItem2(
                          color: Color.fromARGB(255, 245, 249, 249),
                          text: 'Daily mantra',
                          integer: '2',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Your overall progress is',
                        style: TextStyle(
                          color: Color.fromARGB(255, 89, 80, 133),
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '60%',
                        style: TextStyle(
                          color: Color.fromARGB(255, 201, 63, 141),
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  LinearProgressIndicator(
                    color: Color.fromARGB(255, 201, 63, 141),
                    borderRadius: BorderRadius.circular(5),
                    minHeight: 5,
                  ),
                ],
              ),
            ),

            SizedBox(height: 60),
            CardItem3(
              color: Color.fromARGB(255, 246, 245, 251),
              icon: Icon(
                Icons.calendar_today_outlined,
                color: Color.fromARGB(255, 64, 53, 114),
              ),
              title: 'How was your day?',
              text:
                  'Lorem ipsum dolor sit amet, consectetur\n adipscing elit. Ut vel odio en urna ultrice...',
            ),
            SizedBox(height: 20),
            CardItem3(
              color: Color.fromARGB(255, 255, 244, 244),
              icon: Icon(
                Icons.watch_later_outlined,
                color: Color.fromARGB(255, 255, 86, 72),
              ),
              title: 'Current Transit: 3rd House',
              text:
                  'This is demonstrate siblings, hobbies,\n efforts, confidence, friends and short tr...',
            ),
          ],
        ),
      ),
    );
  }
}
