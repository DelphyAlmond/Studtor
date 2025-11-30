import '../models/categoryM.dart';

enum Category {
  algebra,
  geometry,
  physics,
  literature
}

extension CategoryLayout on Category {
  CategoryModel layout(){
    switch(this) {
      case Category.algebra:
        return new CategoryModel("Algebra", "resources/icons/algebraIcon.svg");
      case Category.geometry:
        return new CategoryModel("Geometry", "resources/icons/geometryIcon.svg");
      case Category.literature:
        return new CategoryModel("Literature", "resources/icons/literatureIcon.svg");
      case Category.physics:
        return new CategoryModel("Physics", "resources/icons/physicsIcon.svg");
      // default
    }
  }
}