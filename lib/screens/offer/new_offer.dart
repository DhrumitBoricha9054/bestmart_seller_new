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

  TextEditingController _titleController = TextEditingController();
  TextEditingController _videoUrlController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();

  _sendCreateOfferReq() async {
    dialogShow();
    var res = await OfferRepository().createOffer(
      title: _titleController.text.trim(),
      videoUrl: _videoUrlController.text.trim(),
      description: _descriptionController.text.trim(),
    );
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
      _errors = [];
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
    if (_titleController.text.trim().isEmpty) {
      _errors.add("Title is required");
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
        title: "Add New Video",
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
              buildTitleContainer(context),
              SizedBox(
                height: 14,
              ),
              buildVideoUrlContainer(context),
              SizedBox(
                height: 14,
              ),
              buildDescriptionContainer(context),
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
                    formValidation();
                    if (_errors.isNotEmpty) {
                      ToastComponent.showDialog(_errors.join("\n"),
                          backgroundColor: MyTheme.white,
                          textStyle: TextStyle(color: MyTheme.red),
                          gravity: Toast.center,
                          context: context,
                          duration: Toast.lengthLong);
                    } else {
                      _sendCreateOfferReq();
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

  Column buildTitleContainer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Title",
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
            controller: _titleController,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: "Enter video title",
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  Column buildVideoUrlContainer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Video URL",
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
            controller: _videoUrlController,
            keyboardType: TextInputType.url,
            decoration: InputDecorations.buildInputDecoration_1(
                hint_text: "Enter video URL",
                borderColor: MyTheme.noColor,
                hintTextColor: MyTheme.grey_153),
          ),
        ),
      ],
    );
  }

  Column buildDescriptionContainer(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Description",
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
            controller: _descriptionController,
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
