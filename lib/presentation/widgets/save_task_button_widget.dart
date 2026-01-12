import 'package:flutter/material.dart';

class SaveTaskButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const SaveTaskButtonWidget({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      child: const Icon(Icons.add),
    );
  }
}
