import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';

class MessageNotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const String _channelId = 'message_notifications';
  static const String _channelName = 'Message Notifications';
  static const String _channelDescription = 'Notifications for new messages';

  // Initialize the notification service
  static Future<void> initialize() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Create notification channel for Android
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDescription,
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  // Handle notification tap
  static void _onNotificationTapped(NotificationResponse response) {
    if (response.payload != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(response.payload!);
        _handleMessageNotificationTap(data);
      } catch (e) {
        print('Error parsing notification payload: $e');
      }
    }
  }

  // Handle message notification tap
  static void _handleMessageNotificationTap(Map<String, dynamic> data) {
    final String? peerId = data['peerId'];
    final String? peerName = data['peerName'];
    final String? peerAvatar = data['peerAvatar'];
    final String? messageType = data['type'];

    if (messageType == 'message' && peerId != null) {
      // Navigate to chat screen
      _navigateToChat(peerId, peerName, peerAvatar);
    }
  }

  // Navigate to chat screen (this will be called from main.dart)
  static void _navigateToChat(
      String peerId, String? peerName, String? peerAvatar) {
    // This will be implemented in main.dart to handle navigation
    print('Navigate to chat with: $peerId, $peerName');
  }

  // Send local notification for new message
  static Future<void> showMessageNotification({
    required String senderName,
    required String message,
    required String peerId,
    String? peerAvatar,
    String? conversationId,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
      largeIcon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      styleInformation: BigTextStyleInformation(''),
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    // Create payload for notification tap handling
    final Map<String, dynamic> payload = {
      'type': 'message',
      'peerId': peerId,
      'peerName': senderName,
      'peerAvatar': peerAvatar,
      'conversationId': conversationId,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };

    // Generate unique notification ID
    final int notificationId = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await _localNotifications.show(
      notificationId,
      'New message from $senderName',
      message.length > 50 ? '${message.substring(0, 50)}...' : message,
      notificationDetails,
      payload: jsonEncode(payload),
    );
  }

  // Send push notification via FCM
  static Future<void> sendPushNotification({
    required String recipientToken,
    required String senderName,
    required String message,
    required String peerId,
    String? peerAvatar,
    String? conversationId,
  }) async {
    try {
      // TODO: Get your FCM server key from Firebase Console > Project Settings > Cloud Messaging > Server Key
      final String serverKey =
          'AAAAJ8QZJ8E:APA91bH8QZJ8E...'; // Replace with your actual FCM server key

      print('Sending push notification to: $recipientToken');
      print('Message: $message from $senderName');

      final Map<String, dynamic> notificationData = {
        'to': recipientToken,
        'notification': {
          'title': 'New message from $senderName',
          'body': message.length > 100
              ? '${message.substring(0, 100)}...'
              : message,
          'sound': 'default',
          'badge': 1,
        },
        'data': {
          'type': 'message',
          'peerId': peerId,
          'peerName': senderName,
          'peerAvatar': peerAvatar ?? '',
          'conversationId': conversationId ?? '',
          'senderId': seller_id.$.toString(),
          'timestamp': DateTime.now().millisecondsSinceEpoch.toString(),
        },
        'priority': 'high',
      };

      final response = await http.post(
        Uri.parse('https://fcm.googleapis.com/fcm/send'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'key=$serverKey',
        },
        body: jsonEncode(notificationData),
      );

      if (response.statusCode == 200) {
        print('✅ Push notification sent successfully');
        print('Response: ${response.body}');
      } else {
        print('❌ Failed to send push notification: ${response.statusCode}');
        print('Response: ${response.body}');

        // Check for common FCM errors
        if (response.statusCode == 401) {
          print('🔑 FCM Server Key is invalid or expired');
        } else if (response.statusCode == 400) {
          print('📱 Invalid FCM token or malformed request');
        }
      }
    } catch (e) {
      print('💥 Error sending push notification: $e');
    }
  }

  // Get FCM token for a user (you'll need to store this when users register)
  static Future<String?> getFCMToken() async {
    try {
      return await FirebaseMessaging.instance.getToken();
    } catch (e) {
      print('Error getting FCM token: $e');
      return null;
    }
  }

  // Clear all notifications
  static Future<void> clearAllNotifications() async {
    await _localNotifications.cancelAll();
  }

  // Test notification function for debugging
  static Future<void> testNotification() async {
    try {
      print('🧪 Testing local notification...');
      await showMessageNotification(
        senderName: 'Test User',
        message: 'This is a test notification',
        peerId: 'test123',
        peerAvatar: null,
        conversationId: 'test_conversation',
      );
      print('✅ Test notification sent successfully');
    } catch (e) {
      print('❌ Test notification failed: $e');
    }
  }

  // Clear specific notification
  static Future<void> clearNotification(int notificationId) async {
    await _localNotifications.cancel(notificationId);
  }
}
