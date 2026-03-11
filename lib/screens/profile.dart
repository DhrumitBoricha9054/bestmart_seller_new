import 'package:active_ecommerce_seller_app/custom/input_decorations.dart';
import 'package:active_ecommerce_seller_app/custom/localization.dart';
import 'package:active_ecommerce_seller_app/custom/my_app_bar.dart';
import 'package:active_ecommerce_seller_app/custom/my_widget.dart';
import 'package:active_ecommerce_seller_app/custom/toast_component.dart';
import 'package:active_ecommerce_seller_app/helpers/file_helper.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/profile_repository.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toast/toast.dart';
import '../providers/chat_provider.dart';

class ProfileEdit extends StatefulWidget {
  const ProfileEdit({Key? key}) : super(key: key);

  @override
  _ProfileEditState createState() => _ProfileEditState();
}

class _ProfileEditState extends State<ProfileEdit> {
  ScrollController _mainScrollController = ScrollController();

  String avatar_original = "";

  TextEditingController _nameController = TextEditingController(text: "");
  TextEditingController _phoneController = TextEditingController(text: "");
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _passwordConfirmController = TextEditingController();

  //for image uploading
  final ImagePicker _picker = ImagePicker();
  XFile? _file;

  sellerInfo() async {
    var response = await ProfileRepository().getSellerInfo();
    _nameController.text = response.name.toString();
    if (response.phone != null) {
      _phoneController.text = response.phone.toString();
    }
    avatar_original = response.avatarOriginal ?? '';
    if (avatar_original != null && avatar_original.isNotEmpty) {
      shop_logo.$ = avatar_original;
      await shop_logo.save();
      ChatProvider().updateUser();
    }
    setState(() {});
  }

  chooseAndUploadImage(context) async {
    var status = await Permission.photos.request();

    _file = await _picker.pickImage(source: ImageSource.gallery);

    if (_file == null) {
      ToastComponent.showDialog(
          LangText(context: context).getLocal().common_no_file_chosen,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    //return;
    String base64Image = FileHelper.getBase64FormateFile(_file?.path ?? '');
    String fileName = _file?.path.split("/").last ?? '';
    var profileImageUpdateResponse =
        await ProfileRepository().getProfileImageUpdateResponse(
      image: base64Image,
      filename: fileName,
    );

    if (profileImageUpdateResponse.result == false) {
      ToastComponent.showDialog(profileImageUpdateResponse.message ?? "",
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
      return;
    } else {
      ToastComponent.showDialog(profileImageUpdateResponse.message ?? "",
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
      avatar_original = profileImageUpdateResponse.path ?? '';
      if (avatar_original != null && avatar_original.isNotEmpty) {
        shop_logo.$ = avatar_original;
        await shop_logo.save();
        ChatProvider().updateUser();
      }

      setState(() {});
    }
    // }
  }

  Future<void> _onPageRefresh() async {}

  onPressUpdate() async {
    var name = _nameController.text.toString();
    var password = _passwordController.text.toString();
    var password_confirm = _passwordConfirmController.text.toString();
    var phone = _phoneController.text.toString();

    var change_password = password != "" ||
        password_confirm !=
            ""; // if both fields are empty we will not change user's password

    if (name == "") {
      ToastComponent.showDialog(
          LangText(context: context).getLocal().profile_edit_screen_name_warning,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    if (change_password && password == "") {
      ToastComponent.showDialog(
          LangText(context: context).getLocal().profile_edit_screen_password_warning,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    if (change_password && password_confirm == "") {
      ToastComponent.showDialog(
          LangText(context: context)
              .getLocal()
              .profile_edit_screen_password_confirm_warning,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    if (change_password && password.length < 6) {
      ToastComponent.showDialog(
          LangText(context: context)
              .getLocal()
              .password_otp_screen_password_length_warning,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    if (change_password && password != password_confirm) {
      ToastComponent.showDialog(
          LangText(context: context)
              .getLocal()
              .profile_edit_screen_password_match_warning,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    if (phone != null && phone.length < 10) {
      ToastComponent.showDialog(
          LangText(context: context).getLocal().please_enter_phone,
          context: context,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    var profileUpdateResponse = await ProfileRepository()
        .getProfileUpdateResponse(
            name: name,
            password: change_password ? password : "",
            phone: phone);

    if (profileUpdateResponse.result == false) {
      ToastComponent.showDialog(profileUpdateResponse.message ?? "",
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      ToastComponent.showDialog(profileUpdateResponse.message ?? '',
          context: context, gravity: Toast.center, duration: Toast.lengthLong);
      ChatProvider().updateUser();
      setState(() {});
    }
  }

  @override
  void initState() {
    sellerInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: MyAppBar(
          context: context,
          title: LangText(context: context).getLocal().profile_edit_screen_edit_profile,
        ).show(),
        body: buildBody(context),
      ),
    );
  }

  buildBody(context) {
    if (!is_logged_in.$) {
      return Container(
          height: 100,
          child: Center(
              child: Text(
            LangText(context: context).getLocal().profile_edit_screen_login_warning,
            style: TextStyle(color: MyTheme.font_grey),
          )));
    } else {
      return RefreshIndicator(
        color: MyTheme.app_accent_color,
        backgroundColor: Colors.white,
        onRefresh: _onPageRefresh,
        displacement: 10,
        child: CustomScrollView(
          controller: _mainScrollController,
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                buildTopSection(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(
                    height: 24,
                  ),
                ),
                buildProfileForm(context)
              ]),
            )
          ],
        ),
      );
    }
  }

  buildTopSection() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
          child: Stack(
            children: [
              MyWidget.roundImageWithPlaceholder(
                  height: 120.0,
                  width: 120.0,
                  borderRadius: 60,
                  url: avatar_original),
              /* Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                      color: Color.fromRGBO(112, 112, 112, .3), width: 2),
                  //shape: BoxShape.rectangle,
                ),
                child: ClipRRect(
                    clipBehavior: Clip.hardEdge,
                    borderRadius: BorderRadius.all(Radius.circular(100.0)),
                    child: FadeInImage.assetNetwork(
                      placeholder: 'assets/placeholder.png',
                      image:  "${avatar_original.$}",
                      fit: BoxFit.fill,
                    )),
              ),*/
              Positioned(
                right: 8,
                bottom: 8,
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.all(0),
                      shape: CircleBorder(
                        side: new BorderSide(
                            color: MyTheme.light_grey, width: 1.0),
                      ),
                      backgroundColor: MyTheme.light_grey,
                    ),
                    child: Icon(
                      Icons.edit,
                      color: MyTheme.font_grey,
                      size: 14,
                    ),
                    onPressed: () {
                      chooseAndUploadImage(context);
                    },
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  buildProfileForm(context) {
    return Padding(
      padding:
          const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 16.0, right: 16.0),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                LangText(context: context)
                    .getLocal()
                    .profile_edit_screen_basic_information,
                style: TextStyle(
                    color: MyTheme.grey_153,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                LangText(context: context).getLocal().profile_edit_screen_name,
                style: TextStyle(
                    color: MyTheme.app_accent_color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _nameController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hint_text: "Enter Your Name"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                LangText(context: context).getLocal().profile_phone,
                style: TextStyle(
                    color: MyTheme.app_accent_color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _phoneController,
                  autofocus: false,
                  readOnly: true,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecorations.buildInputDecoration_1(fillColor: Colors.grey.withAlpha(60),
                      hint_text: "+91 987XXXXXX"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                LangText(context: context).getLocal().profile_edit_screen_password,
                style: TextStyle(
                    color: MyTheme.app_accent_color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: 36,
                    child: TextField(
                      controller: _passwordController,
                      autofocus: false,
                      obscureText: true,
                      enableSuggestions: false,
                      autocorrect: false,
                      decoration: InputDecorations.buildInputDecoration_1(
                          hint_text: "• • • • • • • •"),
                    ),
                  ),
                  Text(
                    LangText(context: context)
                        .getLocal()
                        .profile_edit_screen_password_length_recommendation,
                    style: TextStyle(
                        color: MyTheme.textfield_grey,
                        fontStyle: FontStyle.italic),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                LangText(context: context)
                    .getLocal()
                    .profile_edit_screen_retype_password,
                style: TextStyle(
                    color: MyTheme.app_accent_color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _passwordConfirmController,
                  autofocus: false,
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hint_text: "• • • • • • • •"),
                ),
              ),
            ),
            Row(
              children: [
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Container(
                    width: 120,
                    height: 36,
                    decoration: BoxDecoration(
                        border:
                            Border.all(color: MyTheme.textfield_grey, width: 1),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8.0))),
                    child: TextButton(
                      // minWidth: MediaQuery.of(context).size.width,
                      style: TextButton.styleFrom(
                        backgroundColor: MyTheme.app_accent_color,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(8.0))),
                      ),
                      //height: 50,
                      child: Text(
                        LangText(context: context)
                            .getLocal()
                            .profile_edit_screen_btn_update_profile,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                      onPressed: () {
                        onPressUpdate();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
