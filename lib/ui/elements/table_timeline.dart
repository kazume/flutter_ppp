import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/dot.dart';

enum TableStyle { table, timeline }

const defaultColumnOneFlex = 2;
const defaultColumnTwoFlex = 5;

class Timeline extends TableOrTimeline {
  final TimelineSlide slide;

  Timeline({required this.slide})
      : super(
          slide: slide,
          style: TableStyle.timeline,
          columnOneFlex: defaultColumnOneFlex,
          columnTwoFlex: defaultColumnTwoFlex,
        );
}

class PppTable extends TableOrTimeline {
  final TableSlide slide;
  final int columnOneFlex;
  final int columnTwoFlex;

  PppTable({
    required this.slide,
    this.columnOneFlex = defaultColumnOneFlex,
    this.columnTwoFlex = defaultColumnTwoFlex,
  }) : super(
          slide: slide,
          style: TableStyle.table,
          columnOneFlex: columnOneFlex,
          columnTwoFlex: columnTwoFlex,
        );
}

abstract class TableOrTimeline extends StatelessWidget {
  final TableSlide slide;
  final TableStyle style;
  final int columnOneFlex;
  final int columnTwoFlex;

  TableOrTimeline({
    required this.slide,
    required this.style,
    required this.columnOneFlex,
    required this.columnTwoFlex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Stack(
        children: [
          _buildSeparator(),
          ColumnBuilder(
            itemCount: slide.tableRows.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: columnOneFlex,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 20.0,
                            bottom: 20.0,
                            right: 14.0,
                          ),
                          child: Text(
                            slide.tableRows[index].header,
                            style: GoogleFonts.roboto(
                              fontSize: robotoStandardFontSize,
                              fontWeight: FontWeight.w700,
                              color: style == TableStyle.table || index % 2 == 0
                                  ? ColorPalette.primaryTextColor
                                  : ColorPalette.alternateRowTextColor,
                            ),
                          ),
                        ),
                      ),
                      style == TableStyle.timeline
                          ? Dot(
                              size: 8.0,
                              color: style == TableStyle.table || index % 2 == 0
                                  ? ColorPalette.primaryTextColor
                                  : ColorPalette.alternateRowTextColor,
                            )
                          : Container(),
                      Expanded(
                        flex: columnTwoFlex,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 20.0,
                            bottom: 20.0,
                            left: 14.0,
                          ),
                          child: Text(
                            slide.tableRows[index].content!,
                            style: GoogleFonts.roboto(
                              fontSize: robotoStandardFontSize,
                              color: style == TableStyle.table || index % 2 == 0
                                  ? ColorPalette.primaryTextColor
                                  : ColorPalette.alternateRowTextColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  style == TableStyle.table &&
                          index < slide.tableRows.length - 1
                      ? Divider(
                          color: ColorPalette.dividerColor,
                          height: 1,
                        )
                      : Container(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator() {
    return Positioned.fill(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: columnOneFlex,
            child: Container(),
          ),
          HorizontalSpacer(1.8),
          Expanded(
            flex: columnTwoFlex,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: ColorPalette.dividerColor,
                    width: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
