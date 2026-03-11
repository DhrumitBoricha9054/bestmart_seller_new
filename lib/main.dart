import 'dart:convert';
import 'dart:io';
import 'package:active_ecommerce_seller_app/helpers/addon_helper.dart';
import 'package:active_ecommerce_seller_app/helpers/business_setting_helper.dart';
import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/lang_config.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/repositories/product_repository.dart';
import 'package:active_ecommerce_seller_app/screens/notifiction/notification_screen.dart';
import 'package:active_ecommerce_seller_app/screens/splash.dart';
import 'package:active_ecommerce_seller_app/screens/chat_view.dart';
import 'package:active_ecommerce_seller_app/services/message_notification_service.dart';
import 'package:active_ecommerce_seller_app/providers/chat_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:active_ecommerce_seller_app/l10n/app_localizations.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_value/shared_value.dart';
import 'app_config.dart';
import 'helpers/app_preferences.dart';
import 'helpers/common_utils.dart';
import 'package:http/http.dart' as http;

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await showNotification(message);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  if (kDebugMode) {
    HttpOverrides.global = MyHttpOverrides();
  }

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
  ));

  runApp(
    SharedValue.wrapApp(
      MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    setShareValue();
    setDeviceToken();
    initializeNotifications();
    getSubcategory();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleIncomingMessage(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleNotificationTap(message);
    });
  }

  Future<void> initializeNotifications() async {
    await FirebaseMessaging.instance
        .requestPermission(alert: true, badge: true, sound: true);
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    final InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        _handleLocalNotificationTap(response);
      },
    );

    // Initialize message notification service
    await MessageNotificationService.initialize();
  }

  // Handle incoming Firebase messages
  void _handleIncomingMessage(RemoteMessage message) {
    print('Received message: ${message.messageId}');

    // Check if it's a message notification
    if (message.data['type'] == 'message') {
      // Show local notification for message
      _showMessageNotification(message);
    } else {
      // Show regular notification
      showNotification(message);
    }
  }

  // Handle notification tap from Firebase
  void _handleNotificationTap(RemoteMessage message) {
    if (message.data['type'] == 'message') {
      _navigateToChatFromNotification(message.data);
    } else {
      navigatorKey.currentState!
          .push(MaterialPageRoute(builder: (context) => NotificationScreen()));
    }
  }

  // Handle local notification tap
  void _handleLocalNotificationTap(NotificationResponse response) {
    if (response.payload != null) {
      try {
        final Map<String, dynamic> data = jsonDecode(response.payload!);
        if (data['type'] == 'message') {
          _navigateToChatFromNotification(data);
        } else {
          navigatorKey.currentState!.push(
              MaterialPageRoute(builder: (context) => NotificationScreen()));
        }
      } catch (e) {
        print('Error parsing notification payload: $e');
        navigatorKey.currentState!.push(
            MaterialPageRoute(builder: (context) => NotificationScreen()));
      }
    } else {
      navigatorKey.currentState!
          .push(MaterialPageRoute(builder: (context) => NotificationScreen()));
    }
  }

  // Navigate to chat screen from notification
  void _navigateToChatFromNotification(Map<String, dynamic> data) {
    final String? peerId = data['peerId'];
    final String? peerName = data['peerName'];
    final String? peerAvatar = data['peerAvatar'];

    if (peerId != null) {
      navigatorKey.currentState!.push(
        MaterialPageRoute(
          builder: (context) => ChatView(
            peerId: peerId,
            peerName: peerName ?? 'Unknown User',
            peerAvatar: peerAvatar,
          ),
        ),
      );
    } else {
      // Fallback to notification screen
      navigatorKey.currentState!
          .push(MaterialPageRoute(builder: (context) => NotificationScreen()));
    }
  }

  // Show message notification
  void _showMessageNotification(RemoteMessage message) {
    final RemoteNotification? notification = message.notification;
    if (notification != null) {
      // Show local notification for incoming message
      MessageNotificationService.showMessageNotification(
        senderName: message.data['peerName'] ?? 'Unknown User',
        message: notification.body ?? '',
        peerId: message.data['peerId'] ?? '',
        peerAvatar: message.data['peerAvatar'],
        conversationId: message.data['conversationId'],
      );
    }
  }

  void setShareValue() {
    AddonsHelper().setAddonsData();
    BusinessSettingHelper().setBusinessSettingData();
    seller_id.load();
    access_token.load();
    is_logged_in.load();
  }

  void getSubcategory() {
    ProductRepository().getSubCategoryResponse().then((categoryResponse) {
      categoryResponseSharedValue.$ = jsonEncode(categoryResponse);
      categoryResponseSharedValue.save();
    }).catchError((error) {
      print('Error fetching subcategory: $error');
    });
  }

  void setDeviceToken() {
    _firebaseMessaging.getToken().then((token) {
      CommonUtils.printf("Firebase token: $token");
      AppPreference().setDeviceToken(token!);

      // Save FCM token to Firebase for message notifications
      _saveFCMTokenToFirebase(token);
    }).catchError((error) {
      CommonUtils.showRedToast(error.toString(), context);
    });
  }

  // Save FCM token to Firebase
  void _saveFCMTokenToFirebase(String token) async {
    try {
      // Import ChatProvider here to avoid circular dependency
      final chatProvider = ChatProvider();
      await chatProvider.saveFCMToken(token);
    } catch (e) {
      print("Error saving FCM token to Firebase: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.app_name,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: MyTheme.white,
        primaryColor: MyTheme.white,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        hintColor: MyTheme.app_accent_color,
      ),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        AppLocalizations.delegate,
      ],
      supportedLocales: LangConfig().supportedLocales(),
      home: Splash(),
      navigatorKey: navigatorKey,
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

Future<void> showNotification(RemoteMessage message) async {
  final RemoteNotification? notification = message.notification;

  print('notification : - $notification');

  if (notification != null) {
    AndroidNotificationDetails androidNotificationDetails;
    BigPictureStyleInformation? bigPictureStyleInformation;

    if (message.data.containsKey('imageUrl') &&
        message.data['imageUrl'] != null &&
        Uri.tryParse(message.data['imageUrl']!) != null) {
      final String imageUrl = message.data['imageUrl']!;
      try {
        final http.Response response = await http.get(Uri.parse(imageUrl));
        if (response.statusCode == 200) {
          final Uint8List imageBytes = response.bodyBytes;
          bigPictureStyleInformation = BigPictureStyleInformation(
            ByteArrayAndroidBitmap(imageBytes),
            largeIcon: ByteArrayAndroidBitmap(imageBytes),
            contentTitle: notification.title,
            summaryText: notification.body,
            htmlFormatContentTitle: true,
            htmlFormatSummaryText: true,
          );
        }
      } catch (e) {
        print('Error loading image: $e');
      }
    }

    androidNotificationDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications.',
      importance: Importance.high,
      styleInformation: bigPictureStyleInformation,
    );

    int notificationId =
        DateTime.now().millisecondsSinceEpoch ~/ 1000; // Generate unique ID

    await flutterLocalNotificationsPlugin.show(
      notificationId, // Unique ID
      notification.title,
      notification.body,
      NotificationDetails(android: androidNotificationDetails),
      payload: jsonEncode(message.data),
    );
  }

  print('show notification :- ${message.data}');
}
