
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gif_view/gif_view.dart';

import '../my_theme.dart';
import 'main.dart';

class TansactionSucssecView extends StatefulWidget {
  const TansactionSucssecView({super.key});

  @override
  State<TansactionSucssecView> createState() => _TansactionSucssecViewState();
}

class _TansactionSucssecViewState extends State<TansactionSucssecView> {
  late AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _playNotificationSound();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushAndRemoveUntil(context,
          MaterialPageRoute(
            builder: (context) {
              return Main(
                currentIndex: 0,
              );
            },
          ), (route) => false);
    });
  }

  void _playNotificationSound() async {
    try {
      await _audioPlayer
          .play(AssetSource('mixkit-software-interface-start-2574.mp3'));
      print("Sound is playing...");
    } catch (e) {
      print("Error playing sound: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Center(
                  child: GifView.asset(
                    'assets/Untitled design.gif',
                    height: 150,
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  "Transaction successful",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  height: 45,
                  margin: EdgeInsets.only(top: 50, left: 30, right: 30),
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: MyTheme.green,
                      disabledBackgroundColor: MyTheme.grey_153,
                      minimumSize:
                      Size(MediaQuery.of(context).size.width, 50.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6.0),
                        side: BorderSide(color: Colors.transparent, width: 0.0),
                      ),
                    ),
                    child: Text(
                      "Thank You",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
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
