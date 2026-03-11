import 'dart:convert';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:flutter/material.dart';
import 'package:toast/toast.dart';
import '../../custom/localization.dart';
import '../../custom/my_app_bar.dart';
import '../../custom/toast_component.dart';
import '../../repositories/shop_repository.dart';

class ShopTimeView extends StatefulWidget {
  const ShopTimeView({super.key});

  @override
  State<ShopTimeView> createState() => _ShopTimeViewState();
}

class _ShopTimeViewState extends State<ShopTimeView> {
  BuildContext? loadingContext;
  bool hasExistingData = false;
  bool isLoading = true;
  List<Map<String, dynamic>> shopHours = [
    {
      "day": "Monday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Tuesday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Wednesday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Thursday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Friday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Saturday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    },
    {
      "day": "Sunday",
      "first_open_time": "",
      "first_close_time": "",
      "second_open_time": "",
      "second_close_time": "",
      "is_lunch": false,
      "is_closed": false
    }
  ];

  Future<bool> getShopTime() async {
    isLoading = true;
    var response = await ShopRepository().getShopTime();
    isLoading = false;
    if (response.data != null && response.data!.isNotEmpty) {
      shopHours =
          response.data?.map((shopTime) => shopTime.toJson()).toList() ?? [];
      hasExistingData = true;
    }

    setState(() {});
    return true;
  }

  loadingShow(BuildContext myContext) {
    return showDialog(
      context: myContext,
      builder: (BuildContext context) {
        loadingContext = context;
        return AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 10),
              Text("${LangText(context: context).getLocal().common_loading}"),
            ],
          ),
        );
      },
    );
  }

  storeTimeApi() async {
    // Validate all open days have time slots filled
    for (var day in shopHours) {
      if (!day['is_closed']) {
        if (day['first_open_time'].isEmpty || day['first_close_time'].isEmpty) {
          ToastComponent.showDialog(
            'Please select opening hours for ${day['day']}',
            context: context,
            backgroundColor: MyTheme.white,
            duration: Toast.lengthLong,
            gravity: Toast.center,
          );
          return;
        }

        if (day['is_lunch'] &&
            (day['second_open_time'].isEmpty ||
                day['second_close_time'].isEmpty)) {
          ToastComponent.showDialog(
            'Please select after lunch hours for ${day['day']}',
            context: context,
            backgroundColor: MyTheme.white,
            duration: Toast.lengthLong,
            gravity: Toast.center,
          );
          return;
        }
      }
    }

    var postBody = jsonEncode({
      "timings": shopHours,
    });

    loadingShow(context);
    try {
      var response = await ShopRepository().storeShopTime(postBody);
      Navigator.pop(loadingContext!);
      ToastComponent.showDialog(
        response.message ?? 'Shop hours saved successfully',
        context: context,
        backgroundColor: MyTheme.white,
        duration: Toast.lengthLong,
        gravity: Toast.center,
      );
      if (!hasExistingData) {
        setState(() {
          hasExistingData = true;
        });
      }
    } catch (e) {
      Navigator.pop(loadingContext!);
      ToastComponent.showDialog(
        'Failed to save shop hours',
        context: context,
        backgroundColor: MyTheme.white,
        duration: Toast.lengthLong,
        gravity: Toast.center,
      );
    }
  }

  updateTimeApi() async {
    for (var day in shopHours) {
      if (!day['is_closed']) {
        if (day['first_open_time'].isEmpty || day['first_close_time'].isEmpty) {
          ToastComponent.showDialog(
            'Please select opening hours for ${day['day']}',
            context: context,
            backgroundColor: MyTheme.white,
            duration: Toast.lengthLong,
            gravity: Toast.center,
          );
          return;
        }

        if (day['is_lunch'] &&
            (day['second_open_time'].isEmpty ||
                day['second_close_time'].isEmpty)) {
          ToastComponent.showDialog(
            'Please select after lunch hours for ${day['day']}',
            context: context,
            backgroundColor: MyTheme.white,
            duration: Toast.lengthLong,
            gravity: Toast.center,
          );
          return;
        }
      }
    }

    var postBody = jsonEncode({
      "timings": shopHours,
    });

    loadingShow(context);
    try {
      var response = await ShopRepository().updateShopTime(postBody);
      Navigator.pop(loadingContext!);
      ToastComponent.showDialog(
        response.message ?? 'Shop hours update successfully',
        context: context,
        backgroundColor: MyTheme.white,
        duration: Toast.lengthLong,
        gravity: Toast.center,
      );
    } catch (e) {
      Navigator.pop(loadingContext!);
      ToastComponent.showDialog(
        'Failed to save shop hours',
        context: context,
        backgroundColor: MyTheme.white,
        duration: Toast.lengthLong,
        gravity: Toast.center,
      );
    }
  }

  Future<void> _selectTime(
      BuildContext context, int index, String timeType) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        final time =
            '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
        shopHours[index][timeType] = time;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    getShopTime();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(context: context, title: "Set your shop timings").show(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: shopHours.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, index) {
                        return _buildDayRow(index);
                      },
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _saveShopHours,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: MyTheme.app_accent_color,
                      ),
                      child: const Text(
                        'Save Store Time',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> _saveShopHours() async {
    if (hasExistingData) {
      await updateTimeApi();
      getShopTime();
    } else {
      storeTimeApi();
    }
  }

  Widget _buildDayRow(int index) {
    final day = shopHours[index]['day'];
    final isClosed = shopHours[index]['is_closed'] as bool;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              day,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Row(
            children: [
              Checkbox(
                value: isClosed,
                activeColor: MyTheme.app_accent_color,
                onChanged: (value) {
                  setState(() {
                    shopHours[index]['is_closed'] = value;
                    if (value == true) shopHours[index]['is_lunch'] = false;
                  });
                },
              ),
              const Text("Closed"),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: isClosed
                ? const Padding(
                    padding: EdgeInsets.only(left: 40),
                    child: Text(
                      "Closed all day",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(left: 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Opening Hours",
                          style: TextStyle(color: Colors.grey),
                        ),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            children: [
                              _buildTimeButton(
                                shopHours[index]['first_open_time'] ?? '',
                                () => _selectTime(
                                    context, index, 'first_open_time'),
                                required: true,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text('-'),
                              ),
                              _buildTimeButton(
                                shopHours[index]['first_close_time'] ?? '',
                                () => _selectTime(
                                    context, index, 'first_close_time'),
                                required: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeButton(String time, VoidCallback onPressed,
      {bool required = false}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        side: BorderSide(
            color: required && time.isEmpty ? Colors.red : Colors.grey),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      child: Text(
        time.isEmpty ? 'Select time' : time,
        style: TextStyle(
          color: time.isEmpty
              ? (required ? Colors.red : Colors.grey)
              : Colors.black,
        ),
      ),
    );
  }
}
