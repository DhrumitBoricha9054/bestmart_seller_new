import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../app_config.dart';
import '../helpers/firebase_constant.dart';
import '../helpers/shared_value_helper.dart';
import '../services/message_notification_service.dart';

class ChatProvider {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  Future<void> updateDataFirestore(String collectionPath, String docPath,
      Map<String, dynamic> dataNeedUpdate) {
    return firebaseFirestore
        .collection(collectionPath)
        .doc(docPath)
        .update(dataNeedUpdate);
  }

  Stream<QuerySnapshot> getChatStream(String groupChatId, int limit) {
    print("groupChatId " + groupChatId);
    return firebaseFirestore
        .collection(FirestoreConstants.pathChatCollection)
        .doc(groupChatId)
        .collection(FirestoreConstants.pathMessageCollection)
        .orderBy(FirestoreConstants.timestamp, descending: true)
        .limit(limit)
        .snapshots();
  }

  void sendMessage(String content, String peerId) async {
    try {
      // Create group chat ID for both directions
      String groupChatId1 = "${seller_id.$}_$peerId";
      String groupChatId2 = "${peerId}_${seller_id.$}";

      // Send message in both directions to ensure both users can see it
      CollectionReference documentReference1 = firebaseFirestore
          .collection(FirestoreConstants.pathChatCollection)
          .doc(groupChatId1)
          .collection(FirestoreConstants.pathMessageCollection);

      CollectionReference documentReference2 = firebaseFirestore
          .collection(FirestoreConstants.pathChatCollection)
          .doc(groupChatId2)
          .collection(FirestoreConstants.pathMessageCollection);

      MessageChat messageChat = MessageChat(
          idFrom: seller_id.$.toString(),
          idTo: peerId,
          timestamp: DateTime.now().millisecondsSinceEpoch.toString(),
          content: content,
          isSeen: false);

      // Add message to both chat collections
      await documentReference1.add(messageChat.toJson());
      await documentReference2.add(messageChat.toJson());

      // Update chat lists for both users
      addToChatList(peerId: peerId);

      // Send notification to the recipient
      await _sendMessageNotification(peerId, content);

      print("Message sent successfully to $peerId");
    } catch (e) {
      print("Error sending message: $e");
    }
  }

  // Send notification for new message
  Future<void> _sendMessageNotification(String peerId, String message) async {
    try {
      print('🔔 Attempting to send notification to peer: $peerId');

      // Get peer user information
      QuerySnapshot peerQuery = await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .where(FirestoreConstants.userId, isEqualTo: peerId)
          .get();

      if (peerQuery.docs.isNotEmpty) {
        print('✅ Peer user found in database');

        // Get seller information for notification
        String sellerName = shop_name.$;
        print('📤 Sending notification from seller: $sellerName');

        // Get peer's FCM token and send push notification
        String? peerFCMToken = await _getUserFCMToken(peerId);
        if (peerFCMToken != null) {
          print(
              '🔑 FCM token found for peer: ${peerFCMToken.substring(0, 20)}...');

          await MessageNotificationService.sendPushNotification(
            recipientToken: peerFCMToken,
            senderName: sellerName,
            message: message,
            peerId: seller_id.$
                .toString(), // Send seller ID as peerId for the recipient
            peerAvatar: shop_logo.$,
            conversationId: "${seller_id.$}_$peerId",
          );
        } else {
          print('❌ No FCM token found for peer: $peerId');
        }
      } else {
        print('❌ Peer user not found in database: $peerId');
      }
    } catch (e) {
      print("💥 Error sending message notification: $e");
    }
  }

  // Get FCM token for a user
  Future<String?> _getUserFCMToken(String userId) async {
    try {
      print('🔍 Looking for FCM token for user: $userId');

      QuerySnapshot userQuery = await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .where(FirestoreConstants.userId, isEqualTo: userId)
          .get();

      if (userQuery.docs.isNotEmpty) {
        var userData = userQuery.docs.first.data() as Map<String, dynamic>;
        String? fcmToken = userData['fcmToken'] as String?;

        if (fcmToken != null && fcmToken.isNotEmpty) {
          print('✅ FCM token found for user $userId');
          return fcmToken;
        } else {
          print('❌ FCM token is null or empty for user $userId');
        }
      } else {
        print('❌ User $userId not found in Firestore');
      }
    } catch (e) {
      print("💥 Error getting FCM token for user $userId: $e");
    }
    return null;
  }

  // Save FCM token for current user
  Future<void> saveFCMToken(String token) async {
    try {
      String firebaseUserId = await getFirebaseUserId();
      if (firebaseUserId.isNotEmpty) {
        await firebaseFirestore
            .collection(FirestoreConstants.pathUserCollection)
            .doc(firebaseUserId)
            .update({'fcmToken': token});
        print("FCM token saved for user: $firebaseUserId");
      }
    } catch (e) {
      print("Error saving FCM token: $e");
    }
  }

  Stream<QuerySnapshot> getMessageCount() {
    return firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(seller_id.$.toString())
        .collection(FirestoreConstants.chatWithUser)
        .snapshots();
  }

  Future<void> addUser() async {
    bool isExists = await checkUserExists();
    if (!isExists) {
      await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .add({
        FirestoreConstants.userId: seller_id.$.toString(),
        FirestoreConstants.userName:
            shop_name.$.isNotEmpty ? shop_name.$ : "Not Available",
        FirestoreConstants.userPhoto: shop_logo.$,
        FirestoreConstants.aboutMe: "",
        FirestoreConstants.isActive: 1,
        FirestoreConstants.userEmail: seller_email.$,
        FirestoreConstants.timestamp: DateTime.now().millisecondsSinceEpoch,
      }).then((value) {
        print("Added User Id ${value.id}");
      }).onError((error, stackTrace) {
        print("failed to insert ${error.toString()}");
      });
    } else {
      print("User alrady exists");
    }
  }

  Future<void> updateUser() async {
    String firebaseId = await getFirebaseUserId();
    if (firebaseId.isNotEmpty) {
      await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .doc(firebaseId)
          .update({
        FirestoreConstants.userName:
            shop_name.$.isNotEmpty ? shop_name.$ : "NA",
        FirestoreConstants.userPhoto: shop_logo.$,
        FirestoreConstants.aboutMe:
            "${DateFormat("HH:mm").format(DateTime.now())}",
        FirestoreConstants.isActive: 1,
        FirestoreConstants.userEmail: seller_email.$,
        FirestoreConstants.timestamp: DateTime.now().millisecondsSinceEpoch,
      }).then((value) {
        print("Seller Update Successfully");
      }).onError((error, stackTrace) {
        print("failed to insert ${error.toString()}");
      });
    } else {
      print("User not available");
    }
  }

  Future<bool> checkUserExists() async {
    var querySnapshop = await firebaseFirestore
        .collection(FirestoreConstants.pathUserCollection)
        .where(FirestoreConstants.userId, isEqualTo: "${seller_id.$}")
        .get();
    if (querySnapshop.docs.isNotEmpty) {
      print("UserId ${querySnapshop.docs.first.id}");
      return true;
    } else {
      return false;
    }
  }

  Future<String> getFirebaseUserId() async {
    var querySnapshop = await firebaseFirestore
        .collection(FirestoreConstants.pathUserCollection)
        .where(FirestoreConstants.userId, isEqualTo: "${seller_id.$}")
        .get();
    if (querySnapshop.docs.isNotEmpty) {
      print("FirebaseUserId ${querySnapshop.docs.first.id}");
      return querySnapshop.docs.first.id;
    } else {
      return "";
    }
  }

  void addToChatList({required String peerId}) async {
    CollectionReference collectionReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc("${seller_id.$}")
        .collection(FirestoreConstants.chatWithUser);

    QuerySnapshot querySnapshot =
        await collectionReference.where("user_id", isEqualTo: peerId).get();

    if (querySnapshot.size > 0) {
      print("User already exists");
    } else {
      collectionReference.add({
        FirestoreConstants.user_id: peerId,
        FirestoreConstants.date: DateTime.now().toString(),
      });
    }

    CollectionReference peerCollectionReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc("${peerId}")
        .collection(FirestoreConstants.chatWithUser);
    QuerySnapshot peerQuerySnapshot = await peerCollectionReference
        .where("user_id", isEqualTo: "${seller_id.$}")
        .get();

    if (peerQuerySnapshot.size > 0) {
      print("User already exists");
      addMessageCount(peerId);
    } else {
      peerCollectionReference.add({
        FirestoreConstants.user_id: "${seller_id.$}",
        FirestoreConstants.date: DateTime.now().toString(),
        FirestoreConstants.newMessagesCountFromUser: 1,
      });
    }
  }

  // New method to get chat list with last message data
  Future<List<Map<String, dynamic>>> getUserChatListWithLastMessage() async {
    try {
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection(FirestoreConstants.userChatList)
          .doc("${seller_id.$}")
          .collection(FirestoreConstants.chatWithUser)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        List<String> idList = [];
        print("Processing ${querySnapshot.docs.length} chat documents");

        querySnapshot.docs.forEach((element) {
          try {
            Map<String, dynamic> mapData =
                element.data() as Map<String, dynamic>;
            // Safely convert user_id to string regardless of its original type
            String userId = mapData['user_id']?.toString() ?? "";
            if (userId.isNotEmpty) {
              idList.add(userId);
            }
            print(
                "Added user_id: $userId (original type: ${mapData['user_id'].runtimeType})");
          } catch (e) {
            print("Error processing chat document: $e");
          }
        });

        print("ChattedWith => " + idList.toString());

        if (idList.isNotEmpty) {
          QuerySnapshot userQuerySnapshot = await firebaseFirestore
              .collection(FirestoreConstants.pathUserCollection)
              .where("authUserId", whereIn: idList)
              .get();

          if (userQuerySnapshot.docs.isNotEmpty) {
            print(
                "Found ${userQuerySnapshot.docs.length} users in Users collection");
            
            // Get last message for each user and sort by timestamp
            List<Map<String, dynamic>> usersWithLastMessage = [];
            
            for (var userDoc in userQuerySnapshot.docs) {
              try {
                var userData = userDoc.data() as Map<String, dynamic>;
                String userId = userData['authUserId']?.toString() ?? "";
                
                if (userId.isNotEmpty) {
                  // Get the last message for this user
                  String groupChatId = "${seller_id.$}_$userId";
                  QuerySnapshot lastMessageQuery = await firebaseFirestore
                      .collection(FirestoreConstants.pathChatCollection)
                      .doc(groupChatId)
                      .collection(FirestoreConstants.pathMessageCollection)
                      .orderBy(FirestoreConstants.timestamp, descending: true)
                      .limit(1)
                      .get();
                  
                  String lastMessage = "";
                  String lastMessageTime = "";
                  String lastMessageSender = "";
                  
                  if (lastMessageQuery.docs.isNotEmpty) {
                    var messageData = lastMessageQuery.docs.first.data() as Map<String, dynamic>;
                    lastMessage = messageData[FirestoreConstants.content]?.toString() ?? "";
                    lastMessageTime = messageData[FirestoreConstants.timestamp]?.toString() ?? "";
                    lastMessageSender = messageData[FirestoreConstants.idFrom]?.toString() ?? "";
                  }
                  
                  usersWithLastMessage.add({
                    'userDoc': userDoc,
                    'userData': userData,
                    'lastMessage': lastMessage,
                    'lastMessageTime': lastMessageTime,
                    'lastMessageSender': lastMessageSender,
                    'userId': userId,
                  });
                }
              } catch (e) {
                print("Error processing user ${userDoc.id}: $e");
              }
            }
            
            // Sort by last message timestamp (most recent first)
            usersWithLastMessage.sort((a, b) {
              String timeA = a['lastMessageTime'] ?? "";
              String timeB = b['lastMessageTime'] ?? "";
              
              if (timeA.isEmpty && timeB.isEmpty) return 0;
              if (timeA.isEmpty) return 1; // Put users without messages at the end
              if (timeB.isEmpty) return -1;
              
              try {
                int timestampA = int.parse(timeA);
                int timestampB = int.parse(timeB);
                return timestampB.compareTo(timestampA); // Descending order (newest first)
              } catch (e) {
                print("Error parsing timestamps: $e");
                return 0;
              }
            });
            
            print("Sorted ${usersWithLastMessage.length} users by last message time");
            return usersWithLastMessage;
          } else {
            print("No users found in Users collection for the given IDs");
            return [];
          }
        } else {
          print("No valid user IDs found in chat list");
          return [];
        }
      } else {
        print("No chat documents found for seller_id: ${seller_id.$}");
        return [];
      }
    } catch (e) {
      print("Error in getUserChatListWithLastMessage: $e");
      print("Error type: ${e.runtimeType}");
      return [];
    }
  }

  Future<List<QueryDocumentSnapshot>> getUserChatList() async {
    try {
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection(FirestoreConstants.userChatList)
          .doc("${seller_id.$}")
          .collection(FirestoreConstants.chatWithUser)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        List<String> idList = [];
        print("Processing ${querySnapshot.docs.length} chat documents");

        querySnapshot.docs.forEach((element) {
          try {
            Map<String, dynamic> mapData =
                element.data() as Map<String, dynamic>;
            // Safely convert user_id to string regardless of its original type
            String userId = mapData['user_id']?.toString() ?? "";
            if (userId.isNotEmpty) {
              idList.add(userId);
            }
            print(
                "Added user_id: $userId (original type: ${mapData['user_id'].runtimeType})");
          } catch (e) {
            print("Error processing chat document: $e");
          }
        });

        print("ChattedWith => " + idList.toString());

        if (idList.isNotEmpty) {
          QuerySnapshot userQuerySnapshot = await firebaseFirestore
              .collection(FirestoreConstants.pathUserCollection)
              .where("authUserId", whereIn: idList)
              .get();

          if (userQuerySnapshot.docs.isNotEmpty) {
            print(
                "Found ${userQuerySnapshot.docs.length} users in Users collection");
            
            // Get last message for each user and sort by timestamp
            List<Map<String, dynamic>> usersWithLastMessage = [];
            
            for (var userDoc in userQuerySnapshot.docs) {
              try {
                var userData = userDoc.data() as Map<String, dynamic>;
                String userId = userData['authUserId']?.toString() ?? "";
                
                if (userId.isNotEmpty) {
                  // Get the last message for this user
                  String groupChatId = "${seller_id.$}_$userId";
                  QuerySnapshot lastMessageQuery = await firebaseFirestore
                      .collection(FirestoreConstants.pathChatCollection)
                      .doc(groupChatId)
                      .collection(FirestoreConstants.pathMessageCollection)
                      .orderBy(FirestoreConstants.timestamp, descending: true)
                      .limit(1)
                      .get();
                  
                  String lastMessage = "";
                  String lastMessageTime = "";
                  
                  if (lastMessageQuery.docs.isNotEmpty) {
                    var messageData = lastMessageQuery.docs.first.data() as Map<String, dynamic>;
                    lastMessage = messageData[FirestoreConstants.content]?.toString() ?? "";
                    lastMessageTime = messageData[FirestoreConstants.timestamp]?.toString() ?? "";
                  }
                  
                  usersWithLastMessage.add({
                    'userDoc': userDoc,
                    'lastMessage': lastMessage,
                    'lastMessageTime': lastMessageTime,
                    'userId': userId,
                  });
                }
              } catch (e) {
                print("Error processing user ${userDoc.id}: $e");
              }
            }
            
            // Sort by last message timestamp (most recent first)
            usersWithLastMessage.sort((a, b) {
              String timeA = a['lastMessageTime'] ?? "";
              String timeB = b['lastMessageTime'] ?? "";
              
              if (timeA.isEmpty && timeB.isEmpty) return 0;
              if (timeA.isEmpty) return 1; // Put users without messages at the end
              if (timeB.isEmpty) return -1;
              
              try {
                int timestampA = int.parse(timeA);
                int timestampB = int.parse(timeB);
                return timestampB.compareTo(timestampA); // Descending order (newest first)
              } catch (e) {
                print("Error parsing timestamps: $e");
                return 0;
              }
            });
            
            // Extract the user documents in sorted order
            List<QueryDocumentSnapshot> sortedUserDocs = usersWithLastMessage
                .map((item) => item['userDoc'] as QueryDocumentSnapshot)
                .toList();
            
            print("Sorted ${sortedUserDocs.length} users by last message time");
            return sortedUserDocs;
          } else {
            print("No users found in Users collection for the given IDs");
            return [];
          }
        } else {
          print("No valid user IDs found in chat list");
          return [];
        }
      } else {
        print("No chat documents found for seller_id: ${seller_id.$}");
        return [];
      }
    } catch (e) {
      print("Error in getUserChatList: $e");
      print("Error type: ${e.runtimeType}");
      return [];
    }
  }

// List chunk(List list, int chunkSize) {
//   List chunks = [];
//   int len = list.length;
//   for (var i = 0; i < len; i += chunkSize) {
//     int size = i+chunkSize;
//     chunks.add(list.sublist(i, size > len ? len : size));
//   }
//   return chunks;
// }
//
// List nums = [1,2,3,4,5];
//
// print(chunk(nums, 2));
// chunk list

  void updateIsSeen(String docId, String peerId) async {
    await firebaseFirestore
        .collection(FirestoreConstants.pathChatCollection)
        .doc("${seller_id.$.toString()}_${peerId}")
        .collection(FirestoreConstants.pathMessageCollection)
        .doc(docId)
        .update({FirestoreConstants.isSeen: true}).then((value) {
      print("IS SEEN UPDATED");
    });
  }

  void addMessageCount(String buyerId) async {
    CollectionReference documentReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(buyerId)
        .collection(FirestoreConstants.chatWithUser);
    documentReference
        .where(FirestoreConstants.user_id, isEqualTo: seller_id.$.toString())
        .get()
        .then((value) {
      documentReference.doc(value.docs.first.id).update({
        FirestoreConstants.newMessagesCountFromUser: FieldValue.increment(1)
      }).then((value) {
        print("COUNT IS UPDATE");
      }).onError((error, stackTrace) {
        print("On Error:  ${error.toString()}");
      });
    }).onError((error, stackTrace) {
      print("On Error:  ${error.toString()}");
    });
  }

  // Method to send automatic reply
  void sendAutoReply(String peerId, String originalMessage) async {
    try {
      // Generate appropriate auto-reply based on message content
      String autoReply = _generateAutoReply(originalMessage);

      // Wait a bit to simulate human response time
      await Future.delayed(Duration(seconds: 2));

      // Send the auto-reply
      sendMessage(autoReply, peerId);

      print("Auto-reply sent to $peerId: $autoReply");
    } catch (e) {
      print("Error sending auto-reply: $e");
    }
  }

  // Generate contextual auto-replies
  String _generateAutoReply(String message) {
    String lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('hello') ||
        lowerMessage.contains('hi') ||
        lowerMessage.contains('hey')) {
      return "Hello! Thank you for contacting us. How can I help you today?";
    } else if (lowerMessage.contains('price') ||
        lowerMessage.contains('cost') ||
        lowerMessage.contains('how much')) {
      return "I'd be happy to help you with pricing information. Let me check the current rates for you.";
    } else if (lowerMessage.contains('order') ||
        lowerMessage.contains('buy') ||
        lowerMessage.contains('purchase')) {
      return "Great! I can help you with your order. Please let me know what you're interested in purchasing.";
    } else if (lowerMessage.contains('delivery') ||
        lowerMessage.contains('shipping')) {
      return "I can provide you with delivery information. What's your location?";
    } else if (lowerMessage.contains('thank') ||
        lowerMessage.contains('thanks')) {
      return "You're welcome! Is there anything else I can help you with?";
    } else if (lowerMessage.contains('problem') ||
        lowerMessage.contains('issue') ||
        lowerMessage.contains('help')) {
      return "I'm here to help! Please describe the issue you're experiencing and I'll do my best to assist you.";
    } else {
      return "Thank you for your message. I've received it and will get back to you shortly. Is there anything specific you'd like to know about our products or services?";
    }
  }

  // Method to mark messages as seen
  void markMessagesAsSeen(String peerId) async {
    try {
      String groupChatId = "${seller_id.$}_$peerId";
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection(FirestoreConstants.pathChatCollection)
          .doc(groupChatId)
          .collection(FirestoreConstants.pathMessageCollection)
          .where(FirestoreConstants.idFrom, isEqualTo: peerId)
          .where(FirestoreConstants.isSeen, isEqualTo: false)
          .get();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await doc.reference.update({FirestoreConstants.isSeen: true});
      }

      print("Messages marked as seen for $peerId");
    } catch (e) {
      print("Error marking messages as seen: $e");
    }
  }

  void setMessageCountToZero(String buyerId) async {
    CollectionReference documentReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(seller_id.$.toString())
        .collection(FirestoreConstants.chatWithUser);
    documentReference
        .where(FirestoreConstants.user_id, isEqualTo: buyerId)
        .get()
        .then((value) {
      documentReference.doc(value.docs.first.id).update(
          {FirestoreConstants.newMessagesCountFromUser: 0}).then((value) {
        print("COUNT IS UPDATE");
      }).onError((error, stackTrace) {
        print("On Error:  ${error.toString()}");
      });
    }).onError((error, stackTrace) {
      print("On Error:  ${error.toString()}");
    });
  }

  // this method is only for setting package visibility to avoid the rejection in appstore
  // just manually set the flag isPackagesVisible  to true after app goes live
  void getPaymentSettings() {
    if (Platform.isAndroid) {
      return;
    }
    firebaseFirestore
        .collection(FirestoreConstants.paymentSettings)
        .doc("1")
        .get()
        .then((value) {
      isPackagesVisible = value.data()?[FirestoreConstants.isPackagesVisible];
      if (value.exists) {
        print("isPackagesVisible " +
            value.data()![FirestoreConstants.isPackagesVisible].toString());
      }
    });
  }
}

class MessageChat {
  String? idFrom;
  String? idTo;
  String? timestamp;
  String? content;
  bool? isSeen;

  //int type;

  MessageChat({this.idFrom, this.idTo, this.timestamp, this.content, this.isSeen
      // this.type,
      });

  Map<String, dynamic> toJson() {
    return {
      FirestoreConstants.idFrom: this.idFrom,
      FirestoreConstants.idTo: this.idTo,
      FirestoreConstants.timestamp: this.timestamp,
      FirestoreConstants.content: this.content,
      FirestoreConstants.isSeen: this.isSeen,
      //FirestoreConstants.type: this.type,
    };
  }

  factory MessageChat.fromDocument(DocumentSnapshot doc) {
    try {
      // Safely extract data with proper type conversion
      String idFrom = doc.get(FirestoreConstants.idFrom)?.toString() ?? "";
      String idTo = doc.get(FirestoreConstants.idTo)?.toString() ?? "";
      String timestamp =
          doc.get(FirestoreConstants.timestamp)?.toString() ?? "";
      String content = doc.get(FirestoreConstants.content)?.toString() ?? "";
      bool isSeen = doc.get(FirestoreConstants.isSeen) ?? false;
      //  int type = doc.get(FirestoreConstants.type);
      return MessageChat(
        idFrom: idFrom,
        idTo: idTo,
        timestamp: timestamp,
        content: content,
        isSeen: isSeen,
      );
    } catch (e) {
      print("Error parsing MessageChat from document: $e");
      // Return a default MessageChat object
      return MessageChat(
        idFrom: "",
        idTo: "",
        timestamp: "",
        content: "",
        isSeen: false,
      );
    }
  }
}
