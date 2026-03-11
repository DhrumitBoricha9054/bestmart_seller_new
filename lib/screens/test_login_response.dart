import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TestLoginResponse extends StatefulWidget {
  String? url;
  String? params;
  String? header;
  String? responseBody;

  TestLoginResponse(
      {Key? key, this.url, this.params, this.header, this.responseBody})
      : super(key: key);

  @override
  State<TestLoginResponse> createState() => _TestLoginResponseState();
}

class _TestLoginResponseState extends State<TestLoginResponse> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Just test"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 20.0,
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(new ClipboardData(text: widget.url ?? ''));
              },
              child: Text(widget.url ?? ''),
            ),
            Container(
              height: 20.0,
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(new ClipboardData(text: widget.params ?? ''));
              },
              child: Text(widget.params ?? ''),
            ),
            Container(
              height: 20.0,
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(new ClipboardData(text: widget.header ?? ''));
              },
              child: Text(widget.header ?? ''),
            ),
            Container(
              height: 20.0,
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(new ClipboardData(text: widget.responseBody ?? ''));
              },
              child: Text(widget.responseBody ?? ''),
            ),
            Container(
              height: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}
