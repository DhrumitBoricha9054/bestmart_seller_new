import 'dart:convert';
import 'package:active_ecommerce_seller_app/custom/device_info.dart';
import 'package:active_ecommerce_seller_app/custom/input_decorations.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/offer_repository.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';

class NewOffer extends StatefulWidget {
  NewOffer({Key? key}) : super(key: key);

  @override
  State<NewOffer> createState() => _NewOfferState();
}

class _NewOfferState extends State<NewOffer> {
  BuildContext? loadingContext;

  List<dynamic> _errors = [];

  TextEditingController _youtubeShortsLinkController = TextEditingController();
  TextEditingController _youtubeShortsDescriptionController =
      TextEditingController();

  String _youtubeShortsLink = "";
  String _youtubeShortsDescription = "";

  // YouTube URL validation function
  bool _isValidYouTubeUrl(String url) {
    if (url.isEmpty) return true; // Optional field
    final youtubeShortsPattern = RegExp(
      r'^https?://(www\.)?(youtube\.com/shorts/|youtu\.be/|youtube\.com/watch\?v=)[\w-]+',
      caseSensitive: false,
    );
    return youtubeShortsPattern.hasMatch(url);
  }

  _sendCreateOfferReq() async {
    _errors = [];
    
    // Build request body with proper field names
    Map<String, dynamic> requestBody = {};
    
    if (_youtubeShortsLink.isNotEmpty) {
      requestBody["youtube_shorts_link"] = _youtubeShortsLink;
    }
    
    if (_youtubeShortsDescription.isNotEmpty) {
      requestBody["youtube_shorts_description"] = _youtubeShortsDescription;
    }
    
    var posBody = jsonEncode(requestBody);
    print("Request body: $posBody");
    
    dialogShow();
    var res = await OfferRepository().createOffer(posBody);
    Navigator.pop(loadingContext!);
    
    if (res.result ?? false) {
      ToastComponent.showDialog(res.message.toString(),
          backgroundColor: MyTheme.white,
          textStyle: TextStyle(color: MyTheme.black),
          gravity: Toast.center,
          context: context,
          duration: Toast.lengthLong);
      Navigator.pop(context);
    } else {
      if (res.message is List) {
        _errors.addAll(res.message);
      } else {
        _errors.add(res.message.toString());
      }
      setState(() {});
    }
  }

  formValidation() {
    _errors = [];
    _youtubeShortsLink = _youtubeShortsLinkController.text.trim();
    _youtubeShortsDescription =
        _youtubeShortsDescriptionController.text.trim();

    if (_youtubeShortsLink.isNotEmpty &&
        !_isValidYouTubeUrl(_youtubeShortsLink)) {
      _errors.add(
          "Please enter a valid YouTube Shorts URL (e.g., https://www.youtube.com/shorts/VIDEO_ID)");
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        context: context,
        title: "Upload YouTube Shorts",
      ).show(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              buildYouTubeShortsLinkContainer(context),
              SizedBox(
                height: 14,
              ),
              buildYouTubeShortsDescriptionContainer(context),
              SizedBox(
                height: 14,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                    _errors.length,
                    (index) => Text(
                          _errors[index],
                          style: TextStyle(fontSize: 15, color: MyTheme.red),
                        )),
              ),
              SizedBox(
                height: 30,
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                    backgroundColor: MyTheme.app_accent_color,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: () {
                    // Get current values from controllers
                    _youtubeShortsLink = _youtubeShortsLinkController.text.trim();
                    _youtubeShortsDescription = _youtubeShortsDescriptionController.text.trim();
                    
                    // Validate form
                    formValidation();
                    
                    // Check if there are validation errors
                    if (_errors.isNotEmpty) {
                      // Show validation errors
                      ToastComponent.showDialog(
                        _errors.join("\n"),
                        backgroundColor: MyTheme.white,
                        textStyle: TextStyle(color: MyTheme.red),
                        gravity: Toast.center,
                        context: context,
                        duration: Toast.lengthLong);
                    } else {
                      // Check if at least one field is filled
                      if (_youtubeShortsLink.isEmpty && _youtubeShortsDescription.isEmpty) {
                        ToastComponent.showDialog(
                          "Please enter at least YouTube Shorts Link or Description",
                          backgroundColor: MyTheme.white,
                          textStyle: TextStyle(color: MyTheme.red),
                          gravity: Toast.center,
                          context: context,
                          duration: Toast.lengthLong);
                      } else {
                        // Proceed with save
                        _sendCreateOfferReq();
                      }
                    }
                  },
                  child: Container(
                    width: DeviceInfo(context).getWidth(),
                    alignment: Alignment.center,
                    height: 48,
                    child: Text(
                      LangText(context: context).getLocal().common_save,
                      style: TextStyle(fontSize: 17, color: MyTheme.white),
                    ),
                  )),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Column buildYouTubeShortsLinkContainer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "YouTube Shorts Link",
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          backgroundColor: MyTheme.white,
          elevation: 5,
          width: DeviceInfo(context).getWidth(),
          height: 45,
          borderRadius: 10,
          child: TextField(
            controller: _youtubeShortsLinkController,
            keyboardType: TextInputType.url,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text:
                    "Enter YouTube Shorts URL (e.g., https://www.youtube.com/shorts/VIDEO_ID)",
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  Column buildYouTubeShortsDescriptionContainer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "YouTube Shorts Description",
          style: TextStyle(
              fontSize: 12,
              color: MyTheme.font_grey,
              fontWeight: FontWeight.bold),
        ),
        SizedBox(
          height: 10,
        ),
        MyWidget.customCardView(
          backgroundColor: MyTheme.white,
          elevation: 5,
          width: DeviceInfo(context).getWidth(),
          height: 100,
          borderRadius: 10,
          child: TextField(
            controller: _youtubeShortsDescriptionController,
            maxLines: 4,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: "Enter video description",
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  dialogShow() {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          loadingContext = context;
          return AlertDialog(
              content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(
                width: 10,
              ),
              Text("${LangText(context: context).getLocal().common_loading}"),
            ],
          ));
        });
  }
}

