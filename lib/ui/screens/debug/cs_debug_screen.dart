import 'dart:math';

import 'package:flutter/material.dart';
import 'package:ppp/data/repository.dart';
import 'package:provider/provider.dart';

class CsDebugScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text('Debug Me! 🤪'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text('A Few Buttons for Demo data...'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                RaisedButton(
                    onPressed: () async {
                      final briefs = await repository.allBriefings();
                      if (briefs.length > 0) {
                        final briefingId = briefs[
                                Random(DateTime.now().millisecondsSinceEpoch)
                                    .nextInt(briefs.length)]
                            .id;
                        await repository.addTextSlideForBriefing(briefingId);
                        Navigator.pop(context);
                      }
                    },
                    child: Text('text')),
                RaisedButton(onPressed: () {}, child: Text('chart')),
                RaisedButton(onPressed: () {}, child: Text('table')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
