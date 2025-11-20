import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html/parser.dart';

htmlWidget({htmlData}){
  var document = parse(htmlData);
  return document.body?.text ?? '';
}



class HtmlTextConverterWidget extends StatelessWidget {
  final String? htmlData;
  final TextStyle? style;

  const HtmlTextConverterWidget({super.key, required this.htmlData, this.style});
  @override
  Widget build(BuildContext context) {
    // Parse HTML and extract plain text
    // String plainText = _extractTextFromHtml(htmlData??"");

    // return Text(
    //   plainText,
    //   style: style,
    // );

    return HtmlWidget('$htmlData',textStyle: style);
  }

// String _extractTextFromHtml(String html) {
//   dom.Document document = parse(html);
//   return document.body!.text;
// }
}
