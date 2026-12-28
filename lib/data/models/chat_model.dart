class ChatModel {
  final String id;
  final String otherId;
  final String lastMessage;
  final String lastSenderId;
  final DateTime time;
  final int unread;
  final bool typing;
  final bool seen;

  ChatModel({
    required this.id,
    required this.otherId,
    required this.lastMessage,
    required this.lastSenderId,
    required this.time,
    required this.unread,
    required this.typing,
    required this.seen,
  });

  factory ChatModel.fromMap(String id, Map map) {
    int unreadVal = 0;
    if (map['unread'] is int) {
      unreadVal = map['unread'];
    } else if (map['unread'] is num) {
      unreadVal = (map['unread'] as num).toInt();
    } else if (map['unread'] is Map) {
      final Map unreadMap = map['unread'];
      unreadVal = unreadMap.values.fold<int>(0, (prev, elem) => prev + (elem is num ? elem.toInt() : 0));
    }

    bool typingVal = false;
    if (map['typing'] is bool) {
      typingVal = map['typing'];
    } else if (map['typing'] is Map) {
      final Map typingMap = map['typing'];
      typingVal = typingMap.values.any((v) => v == true);
    }

    int rawTime = 0;
    if (map['time'] is num) {
      rawTime = (map['time'] as num).toInt();
    } else if (map['time'] != null) {
      rawTime = int.tryParse(map['time'].toString()) ?? 0;
    }

    return ChatModel(
      id: id,
      otherId: map['otherId']?.toString() ?? '',
      lastMessage: map['lastMessage']?.toString() ?? '',
      lastSenderId: map['lastSenderId']?.toString() ?? '',
      time: DateTime.fromMillisecondsSinceEpoch(rawTime),
      unread: unreadVal,
      typing: typingVal,
      seen: map['seen'] == true,
    );
  }
}