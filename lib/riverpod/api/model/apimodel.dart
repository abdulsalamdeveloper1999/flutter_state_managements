import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class Apimodel {
  int? userId;
  int? id;
  String? title;
  String? body;

  Apimodel({this.userId, this.id, this.title, this.body});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  factory Apimodel.fromMap(Map<String, dynamic> map) {
    return Apimodel(
      userId: map['userId'] != null ? map['userId'] as int : null,
      id: map['id'] != null ? map['id'] as int : null,
      title: map['title'] != null ? map['title'] as String : null,
      body: map['body'] != null ? map['body'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Apimodel.fromJson(String source) =>
      Apimodel.fromMap(json.decode(source) as Map<String, dynamic>);

  Apimodel copyWith({int? userId, int? id, String? title, String? body}) {
    return Apimodel(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
    );
  }

  @override
  String toString() {
    return 'Apimodel(userId: $userId, id: $id, title: $title, body: $body)';
  }
}
