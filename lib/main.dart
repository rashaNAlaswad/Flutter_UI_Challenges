import 'package:flutter/material.dart';

import 'animation_chain/loading_animation.dart';
import 'interactive_dismissible_list/interactive_dismissible_list.dart';
import 'interactive_physics_widget/interactive_physics_widget.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          spacing: 16,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InteractiveDismissibleList(),
                  ),
                );
              },
              child: Text('Interactive Dismissible Widget'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InteractivePhysicsWidget(),
                  ),
                );
              },
              child: Text('Interactive Physics Widget'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoadingAnimation()),
                );
              },
              child: Text('Sequential Loading Animation'),
            ),
          ],
        ),
      ),
    );
  }
}
