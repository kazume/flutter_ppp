// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slides_dao.dart';

// ignore_for_file: type=lint
mixin _$SlidesDaoMixin on DatabaseAccessor<Database> {
  $BriefingsTable get briefings => attachedDatabase.briefings;
  $SlidesTable get slides => attachedDatabase.slides;
  $SlideBackupsTable get slideBackups => attachedDatabase.slideBackups;
  Future<int> updateSlidePosition(
      int updateValue, int briefing, int lowerBound, int upperBound) {
    return customUpdate(
      'UPDATE slides SET sort_position = sort_position + ?1 WHERE briefing = ?2 AND sort_position >= ?3 AND sort_position <= ?4',
      variables: [
        Variable<int>(updateValue),
        Variable<int>(briefing),
        Variable<int>(lowerBound),
        Variable<int>(upperBound)
      ],
      updates: {slides},
      updateKind: UpdateKind.update,
    );
  }
}
