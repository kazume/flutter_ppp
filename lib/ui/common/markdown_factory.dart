import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:url_launcher/url_launcher.dart';

class MarkdownFactory {
  static Widget markdownBodyFromAssetFile({
    required String filePath,
    required MarkdownStyleSheet styleSheet,
    String? toReplace,
    String? replaceWith,
  }) {
    return FutureBuilder<String>(
      future: rootBundle.loadString(filePath),
      builder: (context, snapshot) {
        String data = snapshot.data ?? '';
        if (toReplace != null && replaceWith != null) {
          data = data.replaceAll(toReplace, replaceWith);
        }
        return MarkdownBody(
          data: data,
          styleSheet: styleSheet,
          onTapLink: (text, href, title) {
            if (href != null) {
              launch(href);
            }
          },
        );
      },
    );
  }
}