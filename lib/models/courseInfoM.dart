import 'package:stud_platform/enums/category.dart';

class VideoModel {
  static const String defaultDescription =
      'Full detailed info about content of a course and it\'s context';
  // static const String defaultInfo =
  //    'Short description. Aim/core theme/goal of the course.';

  String title;
  String cover; // > img path
  String description;
  String? info;
  Category? category;

  

  // <UPD requirements>
  // + link to module\lib.\course catalog with other video lessons

  VideoModel({this.title = 'VideoLessonTitle',
    this.cover = 'resources/covers/lessonCoverFT.jpg',
    this.description = defaultDescription,
    this.info,
    this.category,
  });
}