import 'package:flutter/material.dart';
import 'package:note_pad/core/constant/app_colors.dart';
import 'package:note_pad/models/note_model.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key, required this.note, required this.onTap,
   
  }); 
  final VoidCallback onTap;

  
final NoteModel note;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.all(3),
        color: primary,
      
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                note.title,
                style: TextStyle(
                  color: onPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                note.content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: onPrimary, fontSize: 13),
              ),
              Text(note.category),
            ],
          ),
        ),
      ),
    );
  }
}
