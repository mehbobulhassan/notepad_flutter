import 'package:flutter/material.dart';
import 'package:note_pad/core/constant/app_colors.dart';

class EmptyNote extends StatelessWidget {
  const EmptyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        textAlign: TextAlign.center,
        "No Notes yet \nCreate your first note",
        style: TextStyle(color: onSurface),
      ),
    );
  }
}
