import 'package:flutter/material.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/screens/chat_view.dart';
import 'package:active_ecommerce_seller_app/screens/conversation.dart';
import 'package:active_ecommerce_seller_app/screens/chat_list.dart';
import 'package:active_ecommerce_seller_app/screens/chat_user_list.dart';
import 'package:active_ecommerce_seller_app/screens/notification_test.dart';

class MessagingTest extends StatefulWidget {
  const MessagingTest({Key? key}) : super(key: key);

  @override
  State<MessagingTest> createState() => _MessagingTestState();
}

class _MessagingTestState extends State<MessagingTest> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messaging Test'),
        backgroundColor: MyTheme.app_accent_color,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Test Messaging Systems',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose a messaging system to test:',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Firebase Chat System
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChatUserList(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: MyTheme.app_accent_color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Firebase Chat System',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),

            // API Chat System
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChatList(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: MyTheme.app_accent_color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'API Chat System',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),

            // Notification Test
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  NotificationTestScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Test Notifications',
                style: TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),

            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Features Implemented:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('✓ Real-time message sending and receiving'),
                    Text('✓ Automatic contextual replies'),
                    Text('✓ Message seen status'),
                    Text('✓ Push notifications for messages'),
                    Text('✓ Click notifications to open chat'),
                    Text('✓ Improved UI/UX'),
                    Text('✓ Error handling'),
                    Text('✓ Both Firebase and API systems'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How to Test:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('1. Choose a chat system above'),
                    Text('2. Start a conversation with a user'),
                    Text('3. Send a message'),
                    Text('4. Wait for automatic reply (2-3 seconds)'),
                    Text('5. Try different message types for varied replies'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
