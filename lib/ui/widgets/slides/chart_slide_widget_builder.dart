import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slide.dart' show Slide;
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:ppp/ui/widgets/spacers.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ChartSlideEditWidget();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return SummaryWidget(
      title: 'Chart',
      iconData: Icons.insert_chart,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    return ChartSlideWidget(slide);
  }
}

class ChartSlideWidget extends StatelessWidget {
  final Slide slide;

  ChartSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    if (slide is ChartSlide) {
      final s = slide as ChartSlide;
      return Column(
        children: <Widget>[
          AspectRatio(
            aspectRatio: 1.5,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              series: s.series,
              tooltipBehavior: TooltipBehavior(enable: true),
            ),
          ),
          SingleChildScrollView(
            child: Text(s.description),
          ),
        ],
      );
    }
    return Center(
      child: Text('Slide not of type ChartSlide'),
    );
  }
}

class ChartSlideEditWidget extends StatefulWidget {
  @override
  _ChartSlideEditWidgetState createState() => _ChartSlideEditWidgetState();
}

class _ChartSlideEditWidgetState extends State<ChartSlideEditWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        VerticalSpacer(12.0),
        TextField(
          decoration: null,
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          style: GoogleFonts.oswald(
            fontSize: 22.0,
            fontWeight: FontWeight.w300,
            color: ColorPalette.accentColor,
          ),
        ),
        VerticalSpacer(12.0),
        Table(
          border: TableBorder.symmetric(
              inside: BorderSide(color: ColorPalette.accentColor)),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(
              children: [
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        'X axis',
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                        ),
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration.collapsed(
                            hintText: 'Label',
                          hintStyle: GoogleFonts.roboto(
                            fontSize: 14.0,
                            color: ColorPalette.accentColor,
                          ),
                        ),
                        textAlign: TextAlign.center,
                        style: GoogleFonts.roboto(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                          color: ColorPalette.accentColor,
                        ),
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                TableCell(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: TextField(
                        decoration: null,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class ChartSlideEditWidgetBloc {}
