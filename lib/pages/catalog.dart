import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stud_platform/models/videoM.dart';
import 'package:stud_platform/services/data.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/categoryM.dart';
import '../services/designPatterns.dart';

class Catalog extends StatefulWidget {
  const Catalog({super.key});

  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {

  List<CategoryModel> catMtemplates = [];
  List<VideoModel> vidMtemplates = [];

  @override
  void initState() {
    catMtemplates = getCat();
    vidMtemplates = getExampleVideoThumbnails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // [ * ] when Drawer added to the Scaffold,
        // a menu icon is assigned to leading to open the drawer
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("S",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontFamily: 'Clother',
              ),
            ),

            Text("T",
              style: TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.w900,
                fontFamily: 'Clother',
              ),
            )
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        centerTitle: true,
        elevation: 8.0, // shadow unlock = height
        surfaceTintColor: Colors.transparent, // [ * ]
        // > to turn off the dark tint on the bar itself
        shadowColor: Colors.black26,
      ),

      body: Container(
        color: Colors.white,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0),
            child: Stack(
              children: [
                Positioned(
                  child: Image.asset(
                      "resources/covers/screenCoverV0.png",
                      fit: BoxFit.cover,
                      height: MediaQuery.of(context).size.height
                      // ^ take full height of current screen
                  ),
                ),
                Column (
                  // crossAxisAlignment: CrossAxisAlignment.stretch,
                  // ^ [ ! ] key to fill whole screen width
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: 70,
                      child: ListView.builder(
                        // shrinkWrap: true,
                          // ^ counts min-possible height of parent (SizedBox),
                          // based on max from inner el.-ts
                        scrollDirection: Axis.horizontal,
                        itemCount: catMtemplates.length,
                        itemBuilder: (context, index) {
                          return CategoryMark(img: catMtemplates[index].icon,
                          catNaming: catMtemplates[index].name);
                        }
                      )
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Feed",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              fontFamily: 'MarvinVisions',
                            ),
                          )
                        ],
                      )
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6),
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: vidMtemplates.length,
                          itemBuilder: (context, index) {
                            return buildCourseThumbnail(
                                vidMtemplates[index].cover,
                                vidMtemplates[index].title,
                                vidMtemplates[index].info);
                          }
                        )
                      )
                    )
                  ]
                )
              ]
            )
          )
      ),
    );
  }

  Widget buildCourseThumbnail(String urlImgPath,
      String? title, String? info) =>
    Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      child: Stack(
      children: [
        ClipPath(
          clipper: ThumbnailClipper(cutoutWidth:
            MediaQuery.of(context).size.width * 0.68,
          borderRadius: 20),
            child: Image.asset(
              urlImgPath,
              fit: BoxFit.fitHeight, // \cover
              height: 332 // *
          ),
        ),
        // + circle button '>' follow [ ! ] <<
        Container(
          width: MediaQuery.of(context).size.width * 0.67,
          height: 108, // *
          margin: EdgeInsets.only(top: 220), // *
          decoration: BoxDecoration(color: Colors.deepOrange,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18))),
          child: Column(
            // (title > next, under - short info)
            children:
            [ // (title + category icon, if stated)
              Row(
                children: [
                  Expanded( // ← [ ! ]
                    child: Padding(padding: EdgeInsets.only(top: 10,
                        left: 14, right: 10),
                      child: Text( title ?? '[ No title given ]',
                        style: TextStyle(
                          color: Colors.black,
                          height: 0.96, // ← Interline
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Clother',
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2
                      ),
                    ),
                  )
                ]
              ),
              Expanded(
                child: Padding(padding: EdgeInsets.only(top: 8,
                    left: 14, right: 10),
                  child: Text( info ?? '\nSee the whole description...',
                      style: TextStyle(
                        color: Colors.black,
                        height: 1.0, // ← Interline
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Clother',
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2
                  ),
                ),
              )
            ]
          )
        ),
        Container(
          margin: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.711,
              top: 236),
          width: MediaQuery.of(context).size.width * 0.19,
          height: MediaQuery.of(context).size.width * 0.19,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(48),
            color: Colors.black
          ),
          child: Center(
            child: SvgPicture.asset(
              'resources/icons/chip_extraction.svg',
              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              width: 40,
              height: 40
            ),
          )
        )
      ]
    )
  );
}


class CategoryMark extends StatelessWidget {
  final img, catNaming;
  CategoryMark({this.catNaming, this.img});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children:
      [
      // Back-colored-plashka (takes space behind)
      Positioned.fill( // - fill the SizedBox, not to overfill boundaries
        child: Container(
          margin: EdgeInsets.only(left: 2, right: 2, bottom: 4),
          // ^ hides the color closer to the center of plashka
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            color: Colors.deepOrange
          )
        )
      ),
      Container(
        padding: EdgeInsets.only(right: 14, left: 4, bottom: 2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          )
        ),
        child: Row (
          // default crossAxisAlignment: -> .center, already
          children:
          [
          SvgPicture.asset(
              img,
              width: 60,
              height: 60
          ),
          Text(
            catNaming,
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontFamily: 'Clother'
            ),
          )
          ]
        )
      )
      ]
    );
  }
}
