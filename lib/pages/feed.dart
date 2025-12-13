import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:stud_platform/models/videoM.dart';
import 'package:stud_platform/services/data.dart';

import '../models/categoryM.dart';
import '../services/designPatterns.dart';

final Color _mainColor = Color(0xFFEAEAEA);
final Color _accentColor = Color(0xFFD4420D);
final Color _additionalColor = Colors.white;

class Catalog extends StatefulWidget {
  const Catalog({super.key});

  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {

  double get screenWidth => MediaQuery.of(context).size.width;
  double globalBR = 10;

  double get thumbnailH => MediaQuery.of(context).size.height * 0.32;
  double get cutoutW => screenWidth * 0.68;
  double get cutoutH => screenWidth * 0.214;

  final double _panelWidth = 112; // panel stated strict-w
  // gap can be calculated as: _panelWidth + _panelPosition
  late double _visibleInitWdiff = 0;
  late double _panelPosition = 0; // (for space between icons and screen b-side)
  // hidden position of bar-panel, 20 left
  // [ * ] pinned to the [gap] with side icon (width)

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // When 'context' become available:
    _visibleInitWdiff = screenWidth * 0.11; // [gap] from right side
    _panelPosition = -(_panelWidth - _visibleInitWdiff); // init.-pos.
  }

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
    // _visibleInitWdiff = screenWidth * 0.12; // [gap] from right side
    // _panelPosition = 8 - (_panelWidth - _visibleInitWdiff); // init.-pos.

    return Scaffold(

      body: Stack(
        children: [
          Container(
            color: _mainColor,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 36),
              child: Stack(
                children: [
                  Positioned(
                    child: Image.asset(
                      "resources/covers/screenCoverV0.png",
                      fit: BoxFit.fitWidth,
                      width: MediaQuery.of(context).size.width
                      // height: MediaQuery.of(context).size.height
                      // ^ take full w/h of current screen
                    )
                  ),
                  Column (
                    // crossAxisAlignment: CrossAxisAlignment.stretch,
                    // ^ [ ! ] key to fill whole screen width
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 60,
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
                      SizedBox(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.88,
                                child: TextField(
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: screenWidth * 0.028,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'MarvinVisions',
                                    ),
                                    // controller: _searchController,
                                    decoration: InputDecoration(
                                      hintText: 'What are you looking for?...',
                                      prefixIcon: Icon(Icons.search_rounded),

                                      enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(32),
                                          borderSide: BorderSide(
                                              color: _mainColor,
                                              width: 3)
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: _accentColor,
                                              width: 4),
                                          borderRadius: BorderRadius.circular(32)
                                      ),

                                      filled: true, // background
                                      fillColor: _additionalColor,

                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      isDense: true, // compact size
                                    )

                                  // < Events >
                                  // onChanged: (value) => _performSearch(value),
                                  // onSubmitted: (value) => _performSearch(value),
                                )
                              )
                            )
                          ]
                        )
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              // [ ! ]
                              horizontal: 6),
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
        // < end of the video feed >

        // Draggable BAR-PANEL
        // (1st under-layer)
        Positioned(
          right: _panelPosition,
          top: MediaQuery.of(context).size.height * 0.12,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _panelPosition = // from right to left:
                    // delta.dx < 0 (-px) >>
                    (_panelPosition - details.delta.dx)
                    // -(-px) -> +px
                    .clamp(-_panelWidth, 0); // [ ! ] << : 0
                    // drag lim boundaries (from-to)
                });
              },
              onHorizontalDragEnd: (details) {
                setState(() {
                  // auto-open/close
                  if (_panelPosition > -_panelWidth / 2) {
                    _panelPosition = 0;
                  } else {
                    _panelPosition = -(_panelWidth - _visibleInitWdiff);
                  }
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 300),
                width: _panelWidth,
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: _mainColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    bottomLeft: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ]
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // personal data
                    buildMenuItem(Icons.person_pin, "Profile"),
                    // courses-modules saved (watch further)
                    buildMenuItem(Icons.turned_in, "Library"),
                    // calendar-plan, group/individual appointments
                    buildMenuItem(Icons.table_chart_rounded, "Timetable"),
                    // achievements
                    buildMenuItem(Icons.bar_chart_rounded, "Progress"),
                    // notification switch-on/off + messages
                    buildMenuItem(Icons.volume_down_rounded, "")
                    // ..."Notify")
                  ],
                ),
              ),
            ),
          ),
        // GestureDetector [ ! ] > swipe from RIGHT
        // Swipe (LAST layer - area-trigger to drag)
        // *(didn't work out)
        ],
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String text) {
    return GestureDetector(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6),
        child: Row(
          // default : mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(icon,
                  size: _visibleInitWdiff - 28,
                  color: _accentColor)
            ),
            Text(
              text,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w700,
                fontFamily: 'Clother',
                fontSize: screenWidth * 0.02,
              )
            )
          ]
        )
      )
    );
  }

  Widget buildCourseThumbnail(String urlImgPath,
      String? title, String? info) =>
    Container(
      margin: EdgeInsets.only(bottom: 8), // top: -X [ ! ]
      child: Stack(
      children: [
        ClipPath(
          clipper: ThumbnailClipper(
            cutoutWidth: cutoutW,
            cutoutHeight: cutoutH,
            borderRadius: globalBR),
            child: Image.asset(
              urlImgPath,
              fit: BoxFit.cover, // \cover
              height: thumbnailH // *
          )
        ),
        Container(
          width: cutoutW,
          height: cutoutH, // *
          margin: EdgeInsets.only(top: thumbnailH - cutoutH - 10), // *
          decoration: BoxDecoration(color: _additionalColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(globalBR),
              bottomLeft: Radius.circular(globalBR),
              bottomRight: Radius.circular(globalBR)
            )
          ),
          child: Column(
            // (title > next, under - short info)
            children:
            [ // (title + category icon, if stated)
              Row(
                children: [
                  Expanded( // ← [ ! ]
                    child: Padding(padding: EdgeInsets.only(top: 6,
                        left: 8, right: 10),
                      child: Text( title ?? '[ No title given ]',
                        style: TextStyle(
                          height: 0.96, // ← Interline
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Clother',
                          fontSize: screenWidth * 0.036
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2
                      )
                    )
                  )
                ]
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 6,
                  left: 8, right: 10),
                  child: Text( info ?? 'See the whole description...',
                    style: TextStyle(
                      height: 1.0, // ← Interline
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Clother',
                      fontSize: screenWidth * 0.026
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3
                  )
                )
              )
            ]
          )
        ),
        Container(
          margin: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.72,
            top: thumbnailH - cutoutH + 8),
          width: MediaQuery.of(context).size.width * 0.16,
          height: MediaQuery.of(context).size.width * 0.16,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(48),
            color: Colors.black
          ),
          child: Center(
            child: SvgPicture.asset(
              'resources/icons/chip_extraction.svg',
              colorFilter: ColorFilter.mode(_mainColor, BlendMode.srcIn),
              width: 32,
              height: 32
            )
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
          margin: EdgeInsets.only(left: 2, right: 2, bottom: 8),
          // ^ hides the color closer to the center of plashka
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20)
            ),
            color: _accentColor
          )
        )
      ),
      Container(
        padding: EdgeInsets.only(top: 10, right: 14, left: 4, bottom: 6),
        decoration: BoxDecoration(
          color: _mainColor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20)
          )
        ),
        child: Row (
          // default crossAxisAlignment: -> .center, already
          children:
          [
          SvgPicture.asset(
            img,
            width: 32,
            height: 32
          ),
          SizedBox( width: 4, ),
          Text(
            catNaming,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontFamily: 'Clother',
              fontSize: 12
            )
          )
          ]
        )
      )
      ]
    );
  }
}
