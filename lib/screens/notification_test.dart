import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:active_ecommerce_seller_app/services/message_notification_service.dart';
import 'package:active_ecommerce_seller_app/providers/chat_provider.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';

class NotificationTestScreen extends StatefulWidget {
  @override
  _NotificationTestScreenState createState() => _NotificationTestScreenState();
}

class _NotificationTestScreenState extends State<NotificationTestScreen> {
  String? _fcmToken;
  String _logText = '';
  final ChatProvider _chatProvider = ChatProvider();

  @override
  void initState() {
    super.initState();
    _getFCMToken();
  }

  Future<void> _getFCMToken() async {
    try {
      String? token = await FirebaseMessaging.instance.getToken();
      setState(() {
        _fcmToken = token;
      });
      _addLog('FCM Token: ${token?.substring(0, 20)}...');
    } catch (e) {
      _addLog('Error getting FCM token: $e');
    }
  }

  void _addLog(String message) {
    setState(() {
      _logText += '${DateTime.now().toString().substring(11, 19)}: $message\n';
    });
  }

  Future<void> _testLocalNotification() async {
    _addLog('Testing local notification...');
    try {
      await MessageNotificationService.testNotification();
      _addLog('✅ Local notification test completed');
    } catch (e) {
      _addLog('❌ Local notification test failed: $e');
    }
  }

  Future<void> _testPushNotification() async {
    _addLog('Testing push notification...');
    if (_fcmToken == null) {
      _addLog('❌ No FCM token available');
      return;
    }

    try {
      await MessageNotificationService.sendPushNotification(
        recipientToken: _fcmToken!,
        senderName: 'Test Seller',
        message: 'This is a test push notification',
        peerId: 'test123',
        peerAvatar: null,
        conversationId: 'test_conversation',
      );
      _addLog('✅ Push notification test completed');
    } catch (e) {
      _addLog('❌ Push notification test failed: $e');
    }
  }

  Future<void> _saveFCMToken() async {
    if (_fcmToken == null) {
      _addLog('❌ No FCM token to save');
      return;
    }

    _addLog('Saving FCM token to Firebase...');
    try {
      await _chatProvider.saveFCMToken(_fcmToken!);
      _addLog('✅ FCM token saved successfully');
    } catch (e) {
      _addLog('❌ Failed to save FCM token: $e');
    }
  }

  Future<void> _checkNotificationPermissions() async {
    _addLog('Checking notification permissions...');
    try {
      NotificationSettings settings =
          await FirebaseMessaging.instance.getNotificationSettings();
      _addLog('Authorization status: ${settings.authorizationStatus}');
      _addLog('Alert: ${settings.alert}');
      _addLog('Badge: ${settings.badge}');
      _addLog('Sound: ${settings.sound}');
    } catch (e) {
      _addLog('❌ Error checking permissions: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification Test'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FCM Token:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _fcmToken != null
                          ? '${_fcmToken!.substring(0, 50)}...'
                          : 'Loading...',
                      style: TextStyle(fontFamily: 'monospace', fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _testLocalNotification,
                    child: Text('Test Local'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _testPushNotification,
                    child: Text('Test Push'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveFCMToken,
                    child: Text('Save Token'),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _checkNotificationPermissions,
                    child: Text('Check Perms'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Debug Log:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            _logText.isEmpty ? 'No logs yet...' : _logText,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
