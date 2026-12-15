class UserModel {
  final String uid;
  final String name;
  final String email;
  final bool isOnline;
  final DateTime createdAt;
  final DateTime lastSeen;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.isOnline,
    required this.createdAt,
    required this.lastSeen,
  });


  String get initial => name.isEmpty ? '?' : name[0].toUpperCase();

  Map<String, dynamic> toMap(){
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "isOnline": isOnline,
      "createdAt": createdAt.millisecondsSinceEpoch,
      "lastSeen": lastSeen.millisecondsSinceEpoch,
    };
  }

  factory UserModel.fromMap(Map<dynamic, dynamic> map) => UserModel(
    uid: map["uid"] ?? '',
    name: map["name"] ?? '',
    email: map["email"] ?? '',
    isOnline: map["isOnline"] == true || map['isOnline'] == 1,
    createdAt: DateTime.fromMillisecondsSinceEpoch(map["createdAt"]),
    lastSeen: DateTime.fromMillisecondsSinceEpoch(map["lastSeen"]),
  );


}
