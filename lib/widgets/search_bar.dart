import 'package:flutter/material.dart';
import 'package:note_pad/core/constant/app_colors.dart';

class NoteSearchBar extends StatelessWidget {
  const NoteSearchBar({super.key, required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(25),
      ),
      child: TextField(
        onChanged: onChanged,
        style: TextStyle(color: Colors.white), 
        cursorColor: Colors.white,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          
          hintText: "Search Note...",
          hintStyle: TextStyle(
            color: onPrimary,
            fontSize: 15,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: onPrimary,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 50,
            minHeight: 50,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 15,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}











// import 'package:flutter/material.dart';
// import 'package:note_pad/core/constant/app_colors.dart';

// class NoteSearchBar extends StatelessWidget {
//   const NoteSearchBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       //padding: EdgeInsets.all(10),
//       height: 50, 
//       width: double.infinity, 
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(25),
//         color: primary, 
//       ), child: TextField(
//         textAlignVertical: TextAlignVertical.center,
//         decoration: InputDecoration( 
//           hint: Text("Search Note..." , style: TextStyle(color: onPrimary, fontSize: 15),),
//           prefixIcon: Icon(Icons.search, color: onPrimary,),
//           border: InputBorder.none, 
//           contentPadding: EdgeInsets.symmetric(vertical: 15)
//         ),
        
//       ),
//     );
//   }
// }