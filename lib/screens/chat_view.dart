import 'package:active_ecommerce_seller_app/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_seller_app/my_theme.dart';
import 'package:active_ecommerce_seller_app/providers/chat_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../helpers/firebase_constant.dart';

class ChatView extends StatefulWidget {
  final String? peerId;
  final String? peerName;
  final String? peerAvatar;

  const ChatView({super.key, this.peerId, this.peerName, this.peerAvatar});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  ChatProvider chatProvider = ChatProvider();
  TextEditingController textEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  String groupChatId = "";
  String currentUserId = '';

  List<QueryDocumentSnapshot> listMessage = [];
  int _limit = 20;
  final int _limitIncrement = 20;
  bool isLoading = false;
  bool isShowSticker = false;
  String imageUrl = "";

  final ScrollController listScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    listMessage.clear();
    currentUserId = seller_id.$.toString();
    groupChatId = "${seller_id.$}_${widget.peerId}";
    focusNode.addListener(onFocusChange);
    listScrollController.addListener(_scrollListener);
    chatProvider.markMessagesAsSeen(widget.peerId ?? '');
  }

  _scrollListener() {
    if (!listScrollController.hasClients) return;
    if (listScrollController.offset >=
            listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange &&
        _limit <= listMessage.length) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }

  void onFocusChange() {
    if (focusNode.hasFocus) {
      setState(() {
        isShowSticker = false;
      });
    }
  }

  void onSendMessage(String content) {
    if (content.trim().isNotEmpty) {
      textEditingController.clear();
      chatProvider.sendMessage(content, widget.peerId ?? '');
      chatProvider.markMessagesAsSeen(widget.peerId ?? '');
      if (listScrollController.hasClients) {
        listScrollController.animateTo(0,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.app_accent_color,
        elevation: 0.0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          // Customize your icon here
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.peerName ?? "",
          style: TextStyle(color: MyTheme.white),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: WillPopScope(
          onWillPop: onBackPress,
          child: Stack(
            children: <Widget>[
              Column(
                children: <Widget>[
                  buildListMessage(),
                  buildInput(),
                ],
              ),
              buildLoading()
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLoading() {
    return Positioned(
      child: isLoading ? const LoadingView() : const SizedBox.shrink(),
    );
  }

  Widget buildInput() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: MyTheme.grey_153, width: 0.5)),
          color: Colors.white),
      child: Row(
        children: <Widget>[
          Flexible(
            child: TextField(
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  onSendMessage(value);
                  textEditingController.clear();
                  setState(() {});
                }
              },
              style: const TextStyle(color: MyTheme.black, fontSize: 15),
              controller: textEditingController,
              decoration: InputDecoration(
                hintText: 'Type your message...',
                hintStyle: TextStyle(color: MyTheme.green),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 10.0),
              ),
              focusNode: focusNode,
              autofocus: true,
            ),
          ),
          Material(
            color: Colors.white,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  if (textEditingController.text.trim().isNotEmpty) {
                    onSendMessage(textEditingController.text);
                    textEditingController.clear();
                    setState(() {});
                  }
                },
                color: MyTheme.app_accent_color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildListMessage() {
    return Flexible(
      child: groupChatId.isNotEmpty
          ? StreamBuilder<QuerySnapshot>(
              stream: chatProvider.getChatStream(groupChatId, 20),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.hasData) {
                  listMessage = snapshot.data?.docs ?? [];
                  _checkForNewMessages();
                  if (listMessage.isNotEmpty) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(10),
                      itemBuilder: (context, index) =>
                          buildItem(index, listMessage[index]),
                      itemCount: listMessage.length,
                      reverse: true,
                      controller: listScrollController,
                    );
                  } else {
                    return const Center(
                      child: Text("No message here yet..."),
                    );
                  }
                } else {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: MyTheme.app_accent_color,
                    ),
                  );
                }
              },
            )
          : Center(
              child: CircularProgressIndicator(
                color: MyTheme.red,
              ),
            ),
    );
  }

  void _checkForNewMessages() {
    if (listMessage.isNotEmpty) {
      var latestMessage = listMessage.first;
      MessageChat messageChat = MessageChat.fromDocument(latestMessage);
      if (messageChat.idFrom == widget.peerId && messageChat.isSeen == false) {
        Future.delayed(const Duration(seconds: 1), () {
          chatProvider.sendAutoReply(
              widget.peerId ?? '', messageChat.content ?? '');
        });
      }
    }
  }

  Widget buildItem(int index, DocumentSnapshot document) {
    MessageChat messageChat = MessageChat.fromDocument(document);
    if (messageChat.idFrom == seller_id.$.toString()) {
      return getRightChatView(messageChat, index);
    } else {
      return getLeftChatView(messageChat, index);
    }
  }

  bool isLastMessageLeft(int index) {
    int lastIndex = listMessage.length - 1;
    if (index == lastIndex) {
      return true;
    } else if ((index < lastIndex) &&
        (listMessage[index + 1].get(FirestoreConstants.idFrom) ==
            currentUserId)) {
      debugPrint(
          "idFrom ${listMessage[index + 1].get(FirestoreConstants.idFrom)} userId $currentUserId");
      return true;
    } else {
      return false;
    }
  }

  bool isLastMessageRight(int index) {
    int lastIndex = listMessage.length - 1;
    if (index == lastIndex) {
      return true;
    } else if ((index < lastIndex) &&
        (listMessage[index + 1].get(FirestoreConstants.idFrom) !=
            currentUserId)) {
      debugPrint(
          "idFrom ${listMessage[index + 1].get(FirestoreConstants.idFrom)} userId $currentUserId");
      return true;
    } else {
      return false;
    }
  }

  Future<bool> onBackPress() {
    if (isShowSticker) {
      setState(() {
        isShowSticker = false;
      });
    } else {
      chatProvider.updateDataFirestore(
        FirestoreConstants.pathUserCollection,
        currentUserId,
        {FirestoreConstants.chattingWith: null},
      );
      Navigator.pop(context);
    }

    return Future.value(false);
  }

  Widget getRightChatView(MessageChat messageChat, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: <Widget>[
        Flexible(
          child: Container(
            margin: const EdgeInsets.only(left: 80.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
                  decoration: BoxDecoration(
                      color: MyTheme.app_accent_shado,
                      borderRadius: BorderRadius.circular(8)),
                  margin: const EdgeInsets.only(bottom: 5, right: 10),
                  child: Text(
                    messageChat.content ?? '',
                    style: const TextStyle(color: MyTheme.app_accent_color),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 5, right: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        DateFormat('dd MMM kk:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                                int.parse(messageChat.timestamp ?? ''))),
                        style: TextStyle(color: MyTheme.grey_153, fontSize: 12),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Image.asset(
                        "assets/icon/ic_seen.png",
                        height: 14.0,
                        color: messageChat.isSeen != null &&
                                (messageChat.isSeen ?? false)
                            ? Colors.blueAccent
                            : Colors.grey.shade400,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        isLastMessageRight(index)
            ? Material(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.all(
                  Radius.circular(18),
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.network(
                  shop_logo.$,
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.app_accent_color,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, object, stackTrace) {
                    return const Icon(
                      Icons.account_circle,
                      size: 30,
                      color: MyTheme.app_accent_color,
                    );
                  },
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                ),
              )
            : Container(
                width: 30.0,
              ),
      ],
    );
  }

  Widget getLeftChatView(MessageChat messageChat, int index) {
    var visibilityKey = GlobalKey();
    return VisibilityDetector(
        key: visibilityKey,
        child: IntrinsicWidth(
          child: Container(
            margin: const EdgeInsets.only(bottom: 10, right: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    isLastMessageLeft(index)
                        ? Container(
                            height: 25.0,
                            width: 25.0,
                            clipBehavior: Clip.antiAlias,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            child: Image.network(
                              widget.peerAvatar ?? "",
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: MyTheme.app_accent_color,
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                              errorBuilder: (context, object, stackTrace) {
                                return const Icon(
                                  Icons.account_circle,
                                  size:
                                      25.0, // Ensure size is explicitly a double
                                  color: MyTheme.app_accent_color,
                                );
                              },
                              width: 25.0,
                              // Ensure width is explicitly a double
                              height: 25.0,
                              // Ensure height is explicitly a double
                              fit: BoxFit.cover,
                            ),
                          )
                        : Container(width: 25),
                    Flexible(
                        child: Container(
                      margin: const EdgeInsets.only(right: 80.0),
                      child: IntrinsicWidth(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.fromLTRB(15, 10, 15, 10),
                              decoration: BoxDecoration(
                                  color: MyTheme.app_accent_color,
                                  borderRadius: BorderRadius.circular(8)),
                              margin:
                                  const EdgeInsets.only(left: 10, bottom: 5.0),
                              child: Text(
                                messageChat.content ?? '',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 5),
                                child: Text(
                                  DateFormat('dd MMM kk:mm').format(
                                      DateTime.fromMillisecondsSinceEpoch(
                                          int.parse(
                                              messageChat.timestamp ?? ''))),
                                  style: TextStyle(
                                      color: MyTheme.grey_153, fontSize: 12),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
                  ],
                ),
                // Time
              ],
            ),
          ),
        ),
        onVisibilityChanged: (visibilityInfo) {
          double visiblePercentage = visibilityInfo.visibleFraction * 100;
          if (listMessage.isEmpty || index >= listMessage.length) {
            debugPrint("List is empty or index out of range..............");
            return;
          }
          if (visiblePercentage > 70.0) {
            if (messageChat.isSeen != null && !messageChat.isSeen!) {
              chatProvider.updateIsSeen(
                  listMessage[index].id, messageChat.idFrom ?? '');
              debugPrint("Is Seen Called.........");
            }
            if (index == 0) {
              chatProvider.setMessageCountToZero(messageChat.idFrom ?? '');
            }
          } else {
            debugPrint("Not visible;");
            debugPrint("Is Seen Not Called.........");
          }
        });
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withOpacity(0.8),
      child: const Center(
        child: CircularProgressIndicator(
          color: MyTheme.app_accent_color,
        ),
      ),
    );
  }
}
