import 'package:stud_platform/enums/category.dart';
import 'package:stud_platform/models/categoryM.dart';
import 'package:stud_platform/models/videoM.dart';

List<CategoryModel> getCat() {
  List<CategoryModel> categories = [];

  categories.add(Category.algebra.layout());
  categories.add(Category.geometry.layout());
  categories.add(Category.physics.layout());
  categories.add(Category.literature.layout());

  return categories;
}

List<VideoModel> getExampleVideoThumbnails() {
  List<VideoModel> videos = [];

  VideoModel currentKeeper = new VideoModel();

  currentKeeper.title = 'Векторное движение и тригонометрия';
  currentKeeper.cover = 'resources/covers/lessonCoverMaths.jpg';
  currentKeeper.info = 'Проекции и углы в физике с помощью синусов и косинусов';
  currentKeeper.description = '''Мы разберем, как синусы и косинусы
  используются для нахождения проекций векторных величин
  и определения основных характеристик движения.''';
  currentKeeper.category = Category.physics;
  videos.add(currentKeeper);

  currentKeeper = new VideoModel();
  currentKeeper.title = 'Темы и мотивы в литературе: анализ и пример';
  currentKeeper.cover = 'resources/covers/lessonCoverLiterature.png';
  currentKeeper.info = 'Разбор типичных тем в литературных произведениях';
  currentKeeper.description = '''Мы расскажем о популярных литературных
  мотивах — любви, честности, судьбе, революции — и покажем,
  как их используют авторы для передачи идей.''';
  currentKeeper.category = Category.physics;
  videos.add(currentKeeper);

  currentKeeper = new VideoModel();
  currentKeeper.title = 'Площадь фигуры с помощью интегралов';
  currentKeeper.cover = 'resources/covers/lessonCoverMathsChalkboard.jpg';
  currentKeeper.info = 'Расчет площади за счет интеграции';
  currentKeeper.description = '''В этом видео мы объясним,
  как с помощью определенных интегралов находить площадь
  сложных фигур и сравним методы вычислений.''';
  currentKeeper.category = Category.geometry;
  videos.add(currentKeeper);

  currentKeeper = new VideoModel();
  currentKeeper.title = 'Матрицы и метод наименьших квадратов (МНК)';
  currentKeeper.cover = 'resources/covers/lessonCoverFT.jpg';
  currentKeeper.description = '''В этом видео мы рассмотрим основные
  принципы работы с матрицами и разберём, как применить МНК
  для решения аналитических задач.''';
  currentKeeper.category = Category.algebra;
  videos.add(currentKeeper);

  return videos;
}

