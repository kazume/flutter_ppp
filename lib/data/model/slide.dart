class Slide {
  int id;
  SlideType type;

  String name;
  String content;
  SlideData data;
  DateTime lastEdit;
  int sortPosition;
}

class SlideData {}

enum SlideType {
  Text,
  Chart,
  Checklist,
  Timeline,
  Donut,
  Images,
  Table,
  Bars,
  SwotAnalysis,
  BusinessIdeaPlan,
  MinimumViableProduct,
}
