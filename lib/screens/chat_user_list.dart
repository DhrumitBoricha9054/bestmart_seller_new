import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/providers/chat_provider.dart';
import 'package:active_ecommerce_seller_app/screens/chat_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ChatUserList extends StatefulWidget {
  const ChatUserList({Key? key}) : super(key: key);

  @override
  State<ChatUserList> createState() => _ChatUserListState();
}

class _ChatUserListState extends State<ChatUserList> {
  List<Map<String, dynamic>> chatUsersList = [];
  ChatProvider chatProvider = ChatProvider();
  bool isChatListLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getChatUserList();
  }

  void getChatUserList() async {
    isChatListLoading = true;
    setState(() {});

    try {
      chatUsersList = await chatProvider.getUserChatListWithLastMessage();
      print("Loaded ${chatUsersList.length} chat users with last messages");

      // Debug: Print each user's data safely
      for (int i = 0; i < chatUsersList.length; i++) {
        try {
          var userData = chatUsersList[i]['userData'] as Map<String, dynamic>;
          var lastMessage = chatUsersList[i]['lastMessage'] as String;
          print(
              "Chat user $i: ${userData['authUserName']} - Last message: $lastMessage");
        } catch (e) {
          print("Error printing user $i data: $e");
        }
      }
    } catch (e) {
      print("Error loading chat list: $e");
      print("Error type: ${e.runtimeType}");
      chatUsersList = [];
    }

    isChatListLoading = false;
    setState(() {});
  }

  void _showStartConversationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Start New Conversation"),
          content: Text(
              "To start a new conversation, you need a customer to initiate contact first, or you can contact them through other means."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void _createTestConversation() async {
    try {
      // Create a test user in Firebase
      String testUserId = "test_user_${DateTime.now().millisecondsSinceEpoch}";

      // Add test user to Firebase
      await chatProvider.firebaseFirestore.collection("Users").add({
        "authUserId": testUserId,
        "authUserName": "Test Customer",
        "authUserImage": "https://via.placeholder.com/150",
        "userEmail": "test@example.com",
        "aboutMe": "Test customer for messaging",
        "isActive": 1,
        "timestamp": DateTime.now().millisecondsSinceEpoch,
      });

      // Add to chat list
      await chatProvider.firebaseFirestore
          .collection("UserChatList")
          .doc("${seller_id.$}")
          .collection("chatWithUser")
          .add({
        "user_id": testUserId,
        "date": DateTime.now().toString(),
      });

      // Send a test message
      chatProvider.sendMessage("Hello! This is a test message.", testUserId);

      // Refresh the chat list
      getChatUserList();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Test conversation created successfully!"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print("Error creating test conversation: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error creating test conversation: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: MyTheme.app_accent_color,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
              color: Colors.white), // Customize your icon here
          onPressed: () {
            Navigator.pop(context);
            // Handle back arrow press if needed
          },
        ),
        title: Text(
          "Messages",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: isChatListLoading
          ? Center(
              child: CircularProgressIndicator(
                color: MyTheme.app_accent_color,
              ),
            )
          : chatUsersList.isEmpty
              ? RefreshIndicator(
                  onRefresh: () async {
                    getChatUserList();
                  },
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                      height: MediaQuery.of(context).size.height - 200,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              size: 80,
                              color: Colors.grey[400],
                            ),
                            SizedBox(height: 16),
                            Text(
                              "No conversations yet",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Start a conversation with a customer",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                            SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    _showStartConversationDialog();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: MyTheme.app_accent_color,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 12),
                                  ),
                                  child: Text("Start New Conversation"),
                                ),
                                SizedBox(width: 12),
                                ElevatedButton(
                                  onPressed: () {
                                    _createTestConversation();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 12),
                                  ),
                                  child: Text("Create Test Chat"),
                                ),
                              ],
                            ),
                            SizedBox(height: 16),
                            TextButton(
                              onPressed: () {
                                getChatUserList();
                              },
                              child: Text(
                                "Pull to refresh",
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        // Safely extract data for navigation
                        String peerId = "";
                        String peerName = "";
                        String peerAvatar = "";

                        try {
                          var userData = chatUsersList[index]['userData']
                              as Map<String, dynamic>;
                          peerId = userData["authUserId"]?.toString() ?? "";
                          peerName = userData["authUserName"]?.toString() ??
                              "Unknown User";
                          peerAvatar = userData["authUserImage"]?.toString() ??
                              "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png";
                        } catch (e) {
                          print("Error extracting navigation data: $e");
                          peerId = "";
                          peerName = "Unknown User";
                          peerAvatar =
                              "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png";
                        }

                        if (peerId.isNotEmpty) {
                          Navigator.push(context,
                              CupertinoPageRoute(builder: (context) {
                            return ChatView(
                              peerId: peerId,
                              peerName: peerName,
                              peerAvatar: peerAvatar,
                            );
                          }));
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  "Unable to open chat - invalid user data"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      child:
                          getChatListItem(chatUserData: chatUsersList[index]),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      height: 0.5,
                      margin: EdgeInsets.symmetric(vertical: 10.0),
                      color: Colors.grey,
                    );
                  },
                  itemCount: chatUsersList.length),
    );
  }

  Widget getChatListItem({Map<String, dynamic>? chatUserData}) {
    // Safely extract data with proper type handling
    String userName = "";
    String userImage = "";
    String lastMessage = "";
    String lastMessageTime = "";
    String lastMessageSender = "";

    try {
      if (chatUserData != null) {
        var userData = chatUserData['userData'] as Map<String, dynamic>?;
        if (userData != null) {
          userName = userData["authUserName"]?.toString() ?? "Unknown User";
          userImage = userData["authUserImage"]?.toString() ??
              "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png";
        }

        lastMessage = chatUserData['lastMessage']?.toString() ?? "";
        lastMessageTime = chatUserData['lastMessageTime']?.toString() ?? "";
        lastMessageSender = chatUserData['lastMessageSender']?.toString() ?? "";
      }
    } catch (e) {
      print("Error extracting user data: $e");
      userName = "Unknown User";
      userImage =
          "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png";
    }

    return Container(
      padding: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade200, spreadRadius: 1.0, blurRadius: 1.0)
          ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50.0,
            width: 50.0,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(image: NetworkImage(userImage))),
            child: Image.network(
              userImage,
              fit: BoxFit.cover,
              errorBuilder: (context, object, stacktrace) {
                return Image.network(
                    "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png",
                    height: 50.0,
                    width: 50.0,
                    fit: BoxFit.cover);
              },
            ),
          ),
          SizedBox(
            width: 15.0,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 5.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        userName,
                        style: TextStyle(
                            color: Colors.black54,
                            fontWeight: FontWeight.w500,
                            fontSize: 15.0),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (lastMessageTime.isNotEmpty)
                      Text(
                        _formatTimestamp(lastMessageTime),
                        style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            fontSize: 11.0),
                      ),
                  ],
                ),
                if (lastMessage.isNotEmpty) ...[
                  SizedBox(
                    height: 5.0,
                  ),
                  Row(
                    children: [
                      if (lastMessageSender == seller_id.$.toString())
                        Text(
                          "You: ",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0),
                        ),
                      Expanded(
                        child: Text(
                          lastMessage,
                          style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                              fontSize: 12.0),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(String timestamp) {
    try {
      int timestampInt = int.parse(timestamp);
      DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestampInt);
      DateTime now = DateTime.now();
      DateTime today = DateTime(now.year, now.month, now.day);
      DateTime yesterday = today.subtract(Duration(days: 1));
      DateTime messageDate =
          DateTime(dateTime.year, dateTime.month, dateTime.day);

      if (messageDate == today) {
        // Today - show time
        return DateFormat('HH:mm').format(dateTime);
      } else if (messageDate == yesterday) {
        // Yesterday
        return 'Yesterday';
      } else if (now.difference(dateTime).inDays < 7) {
        // This week - show day name
        return DateFormat('EEEE').format(dateTime);
      } else {
        // Older - show date
        return DateFormat('dd/MM/yy').format(dateTime);
      }
    } catch (e) {
      print("Error formatting timestamp: $e");
      return "";
    }
  }
}
