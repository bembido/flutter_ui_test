import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CardItem extends StatelessWidget {
  const CardItem({super.key, required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      height: 80,
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(colors: colors),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          top: 20,
          bottom: 20,
          right: 30,
        ),
        child: Text(
          'Short news title will be here',
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}

class CardItem2 extends StatelessWidget {
  const CardItem2({
    super.key,
    required this.text,
    required this.integer,
    required this.color,
  });

  final String text;
  final String integer;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color,
      ),
      child: Padding(
        padding: const EdgeInsets.only(right: 12, left: 12, top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              text,
              style: TextStyle(
                color: Color.fromARGB(255, 97, 89, 139),
                fontSize: 10,
              ),
            ),
            SizedBox(height: 18),
            Text(
              integer,
              style: TextStyle(
                color: Color.fromARGB(255, 64, 53, 114),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CardItem3 extends StatelessWidget {
  const CardItem3({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
    required this.color,
  });

  final Icon icon;
  final String title;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 23, bottom: 23, left: 20, right: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          icon,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 16)),
              SizedBox(height: 10),
              Text(
                text,
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          Icon(Icons.arrow_forward_ios_rounded, size: 14),
        ],
      ),
    );
  }
}
