import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              child: Column(
                children: [
                  IconButton(
                    onPressed: () {
                      context.push('/personajes');
                    },
                    icon: Icon(Icons.people),
                    iconSize: 60,
                  ),
                  Text('Personajes'),
                ],
              ),
            ),
            SizedBox(height: 50),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  child: Column(
                    children: [
                      IconButton(
                        onPressed: () {
                          context.push('/episodios');
                        },
                        icon: Icon(Icons.picture_in_picture),
                        iconSize: 60,
                      ),
                      Text('Episodios'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
