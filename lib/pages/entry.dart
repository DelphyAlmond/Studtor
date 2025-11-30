import 'package:flutter/material.dart';

class Entry extends StatefulWidget {
  const Entry({super.key});

  @override
  State<Entry> createState() => _EntryState();
}

class _EntryState extends State<Entry> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Stu",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontFamily: 'Clother',
              )
            ),
            Text("tor",
              style: TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.w900,
                fontFamily: 'Clother',
              )
            )
          ]
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          )
        ),
        centerTitle: true,
        elevation: 8.0, // shadow unlock = height
        surfaceTintColor: Colors.transparent, // [ * ]
        // > to turn off the dark tint on the bar itself
        shadowColor: Colors.black26,
      ),

      body: Stack( // instead of column, to divide
        children: [
          // txt content goes:
          Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width,
            // instead of -
            // padding: EdgeInsets.only(left: 12.0, right: 12.0)
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                // | <<text       | - pin to the left
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // [ * ] empty space container
                  // > move and place text in last third of screen
                  SizedBox(
                    height: 560,
                  ),
                  Text(
                    "Try enhanced\nstudy practice\nwith us.",
                    style: TextStyle(
                      fontFamily: 'Clother',
                      fontSize: 30,
                    )
                  )
                ]
              )
            )
          ),

          // [ ! ] z-indexing =>
          // => the last element - as the one above all before:
          Positioned( // ← absolute position
            top: 60,
            right: -96, // for right side lim.
            child: Container(
              width: 460,
              height: 460,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
              ),
              child: ClipOval(
                child: Image.asset(
                  'resources/covers/lessonCoverTaskExamples.jpg',
                  fit: BoxFit.cover,
                )
              )
            )
          )
        ]
      )
    );
  }
}