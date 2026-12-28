class NotificationModel {
  String id;
  String senderId;
  String? receiverId;
  String text;
  DateTime time;
  bool read;

  NotificationModel({
    required this.id,
    required this.senderId,
    this.receiverId,
    required this.text,
    required this.time,
    required this.read,
  });

  factory NotificationModel.fromMap(String id, Map map) {
    int rawTime = 0;
    if (map['time'] is num) {
      rawTime = (map['time'] as num).toInt();
    } else if (map['time'] != null) {
      rawTime = int.tryParse(map['time'].toString()) ?? 0;
    }

    return NotificationModel(
      id: id,
      senderId: map['senderId']?.toString() ?? '',
      receiverId: map['receiverId']?.toString() ?? '',
      text: map['text']?.toString() ?? '',
      time: DateTime.fromMillisecondsSinceEpoch(rawTime),
      read: map['read'] == true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'receiverId': receiverId,
      'text': text,
      'time': time.millisecondsSinceEpoch,
      'read': read,
    };
  }
}