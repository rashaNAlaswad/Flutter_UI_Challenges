# Flutter UI Challenges Collection

A Flutter project showcasing three interactive UI challenges that demonstrate advanced Flutter widget capabilities, animations, and user interactions.

## 🚀 Features

This project contains three distinct UI challenges:

### 1. 📝 Interactive Dismissible List
A task management interface with drag-and-drop reordering and swipe-to-delete functionality.

**Key Features:**
- **Drag & Drop Reordering**: Reorder tasks by dragging them to new positions
- **Swipe to Delete**: Swipe horizontally on any task to delete it
- **Confirmation Dialog**: Safe deletion with confirmation prompts
- **Undo Functionality**: Snackbar with undo option after deletion
- **Task Completion**: Toggle tasks as complete/incomplete

**Technical Implementation:**
- `ReorderableListView.builder` for drag-and-drop functionality
- `Dismissible` widget for swipe-to-delete
- Custom confirmation dialogs
- State management with `setState`
- SnackBar with undo action

### 2. 🎯 Interactive Physics Widget
A drag-and-drop color matching game with physics-based interactions.

**Key Features:**
- **Drag & Drop Mechanics**: Drag colored balls to matching containers
- **Color Matching Logic**: Only accept balls that match container colors

**Technical Implementation:**
- `Draggable` and `DragTarget` widgets
- `AnimatedContainer` for smooth transitions

### 3. ⚡ Sequential Loading Animation
A mesmerizing loading animation with sequential bouncing circles.

**Key Features:**
- **Sequential Animation**: Three circles animate in sequence with staggered timing
- **Elastic Animation**: Bouncy elastic curve for engaging visual appeal
- **Opacity & Scale Effects**: Combined scaling and opacity animations
- **Infinite Loop**: Continuous repeating animation
- **Smooth Curves**: Custom interval-based animation curves

**Technical Implementation:**
- `AnimationController` with custom duration
- Multiple `Animation<double>` instances for each circle
- `Interval` curves for staggered timing
- `Transform.scale` and `Opacity` widgets
- `Curves.elasticOut` for bouncy effect

## 🎥 Video

https://github.com/user-attachments/assets/671b76cf-2706-4d36-80a1-196136ef27e8

## 🛠️ Technical Stack

- **Framework**: Flutter 3.9.2+
- **Language**: Dart
- **UI Library**: Material Design
- **Animation**: Flutter Animation Framework

## 📱 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- IDE (VS Code, Android Studio, or IntelliJ IDEA)
- Device/Emulator for testing

### Project Structure

```
lib/
├── main.dart                          # Entry point with navigation
├── animation_chain/
│   └── loading_animation.dart         # Sequential loading animation
├── interactive_dismissible_list/
│   ├── data/
│   │   └── helper_data.dart           # Sample task data
│   ├── models/
│   │   └── task.dart                  # Task model
│   ├── widgets/
│   │   └── task_item.dart             # Individual task widget
│   └── interactive_dismissible_list.dart # Main list widget
└── interactive_physics_widget/
    └── interactive_physics_widget.dart # Physics playground
```
