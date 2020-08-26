// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slides_dao.dart';

// **************************************************************************
// DaoGenerator
// **************************************************************************

mixin _$SlidesDaoMixin on DatabaseAccessor<Database> {
  $BriefingsTable get briefings => attachedDatabase.briefings;
  $SlideBackupsTable get slideBackups => attachedDatabase.slideBackups;
  $SlidesTable get slides => attachedDatabase.slides;
  Future<int> updateSlidePosition(
      int updateValue, int briefing, int lowerBound, int upperBound) {
    return customUpdate(
      'UPDATE slides\n    SET sort_position = sort_position + :updateValue\n    WHERE briefing = :briefing AND sort_position >= :lowerBound AND sort_position <= :upperBound',
      variables: [
        Variable.withInt(updateValue),
        Variable.withInt(briefing),
        Variable.withInt(lowerBound),
        Variable.withInt(upperBound)
      ],
      updates: {slides},
      updateKind: UpdateKind.update,
    );
  }
}
