import 'package:flutter/material.dart';

class InteractivePhysicsWidget extends StatefulWidget {
  const InteractivePhysicsWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _InteractivePhysicsWidgetState();
  }
}

class _InteractivePhysicsWidgetState extends State<InteractivePhysicsWidget> {
  static const List<Color> availableColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
  ];

  // Tracks which containers have correct matches
  Map<Color, bool> containerContents = {
    Colors.red: false,
    Colors.blue: false,
    Colors.green: false,
  };

  void _onBallDropped(Color ballColor, Color containerColor) {
    setState(() {
      if (ballColor == containerColor) {
        containerContents[containerColor] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Physics Playground'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          spacing: 16,
          children: [_buildDraggableBallsRow(), _buildDropTargetsRow()],
        ),
      ),
    );
  }

  Widget _buildDraggableBallsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: availableColors
          .map((color) => _buildDraggableBall(color))
          .toList(),
    );
  }

  Widget _buildDropTargetsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: availableColors
          .map((color) => _buildDropTarget(color))
          .toList(),
    );
  }

  Widget _buildDraggableBall(Color color) {
    return Draggable<Color>(
      data: color,
      feedback: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        height: 70,
        width: 70,
      ),
      childWhenDragging: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.3),
        ),
        height: 70,
        width: 70,
      ),
      child: Container(
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
        height: 70,
        width: 70,
      ),
    );
  }

  Widget _buildDropTarget(Color color) {
    return DragTarget<Color>(
      onAcceptWithDetails: (ballColor) {
        _onBallDropped(ballColor.data, color);
      },
      onWillAcceptWithDetails: (ballColor) => ballColor.data == color,
      builder: (context, candidateData, rejectedData) {
        bool isHovering = candidateData.isNotEmpty;
        bool hasCorrectBall = containerContents[color] == true;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: hasCorrectBall ? color : color.withValues(alpha: 0.3),
            border: Border.all(color: color, width: 4),
            borderRadius: BorderRadius.circular(15),
            boxShadow: isHovering
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          child: hasCorrectBall
              ? const Icon(Icons.check, color: Colors.white, size: 40)
              : null,
        );
      },
    );
  }
}
