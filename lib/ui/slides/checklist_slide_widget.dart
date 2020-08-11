import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class ChecklistSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) =>
      ErrorContainer('Checklist Edit not yet implemented');

  @override
  Widget buildInfoWidget(BuildContext context) =>
      ErrorContainer('Checklist Info not yet implemented');

  @override
  Widget buildSummaryWidget(BuildContext context, onTap) =>
      ErrorContainer('Checklist Summary not yet implemented');

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ChecklistSlide) return ChecklistSlideWidget(slide);
    return ErrorContainer('slide is not of type Checklist');
  }

  @override
  String getDefaultName(BuildContext context) => 'Checklist';

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
  }
}

class ChecklistSlideWidget extends StatelessWidget {
  final ChecklistSlide slide;

  const ChecklistSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);

    return ListView.builder(
      itemCount: slide.items.length,
      itemBuilder: (context, index) {
        final item = slide.items[index];
        return ListTile(
          title: Text(item.name),
          leading: GestureDetector(
            onTap: () {
              slide.toggleCheckedAt(index);
              repo.updateSlideDataOf(slide);
            },
            child: Icon(
                item.checked ? Icons.check_box : Icons.check_box_outline_blank),
          ),
        );
      },
    );
  }
}
