import 'package:flutter/material.dart';

class ThumbnailClipper extends CustomClipper<Path> {
  final double borderRadius;
  final double circleRadius = 38;
  final int indentation = 6; // [ * ] space between for border illusion
  // -> take some % of the current screen:
  final double cutoutHeight;
  final double cutoutWidth;

  ThumbnailClipper({this.borderRadius = 10.0,
    this.cutoutHeight = 98,
    this.cutoutWidth = 420
  }); // default if % not stated

  @override
  Path getClip(Size size) { // [ ! ] gets dimens.-n of the picture, masked on
    final path = Path();

    // > start from left side (x: 0, y: 10)
    // - under the hypothetical corner
    path.moveTo(0, borderRadius);
    // > finish top-left rounded corner:
    path.arcToPoint(
      Offset(borderRadius, 0),
      // (x: 10, y: 0), symmetric dot ^
      radius: Radius.circular(borderRadius),
    );
    // first line - full top edge,
    // to the next pre-'rounded corner'-dot (x: W - 10, y: 0)
    path.lineTo(size.width - borderRadius, 0);
    // > fin. top-right rounded corner:
    path.arcToPoint(
      Offset(size.width, borderRadius), // ^ symmetric for corner (x: pW, y: 10)
      // shift to the right edge, right on the
      radius: Radius.circular(borderRadius),
    );
    // > same approach for:
    // > fin. right edge (according to parent's Width & Height)
    path.lineTo(size.width, size.height - circleRadius); // (x: pW, y: pH - 48)
    // > fin. bottom-right rounded corner
    // [ * ] where the custom shaping starts >>
    path.arcToPoint(
      Offset(size.width - circleRadius, size.height), // (x: pW - 48, y: pH)
      radius: Radius.circular(circleRadius),
    );
    // Bottom-left corner in area of cut
    path.lineTo(cutoutWidth + indentation + circleRadius, size.height);
    // it's rounded corner (outer curve)
    path.arcToPoint(
      Offset(cutoutWidth + indentation, size.height - circleRadius),
      radius: Radius.circular(circleRadius),
    );
    /*
    // right cutout edge
    // path.lineTo(cutoutWidth + indentation,
        size.height - cutoutHeight);
    // it's right top rounded corner (inner curve)
    // path.arcToPoint(
    //  Offset(cutoutWidth,
    //      size.height - cutoutHeight - indentation - borderRadius),
    //  radius: Radius.circular(borderRadius),
    );
    */
    path.lineTo(cutoutWidth + indentation,
        size.height - cutoutHeight - indentation - borderRadius);

    // Closer back to start: <...>
    path.lineTo(borderRadius,
        size.height - cutoutHeight - indentation - borderRadius);
    path.arcToPoint(
      Offset(0, size.height - cutoutHeight - indentation - 2 * borderRadius),
      radius: Radius.circular(borderRadius),
    );
    path.lineTo(0, borderRadius);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}