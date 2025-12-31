import 'package:flutter/material.dart';

import 'components/cube_swipe_alert.dart';
import 'parts/cube_swipe_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                CubeSwipeDialog(context: context, widget: const CubeSwipeAlert());
              },
              child: const Text('open'),
            ),
          ],
        ),
      ),
    );
  }
}
