import 'dart:convert';

class AppUserProfile {
  final String uid;
  final String? name;
  final String? email;
  final String? city;
  final String? area;
  final String? avatarUrl; // path or data URI
  final String? playerType; // batsman, bowler, allrounder
  final String? handedness; // right, left
  final String? typeName; // e.g., Opener, Leg Spinner

  const AppUserProfile({
    required this.uid,
    this.name,
    this.email,
    this.city,
    this.area,
    this.avatarUrl,
    this.playerType,
    this.handedness,
    this.typeName,
  });

  AppUserProfile copyWith({
    String? name,
    String? email,
    String? city,
    String? area,
    String? avatarUrl,
    String? playerType,
    String? handedness,
    String? typeName,
  }) {
    return AppUserProfile(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      city: city ?? this.city,
      area: area ?? this.area,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      playerType: playerType ?? this.playerType,
      handedness: handedness ?? this.handedness,
      typeName: typeName ?? this.typeName,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'city': city,
      'area': area,
      'avatarUrl': avatarUrl,
      'playerType': playerType,
      'handedness': handedness,
      'typeName': typeName,
    };
  }

  String toJson() => jsonEncode(toMap());

  factory AppUserProfile.fromMap(Map<String, dynamic> map) {
    return AppUserProfile(
      uid: map['uid'] as String,
      name: map['name'] as String?,
      email: map['email'] as String?,
      city: map['city'] as String?,
      area: map['area'] as String?,
      avatarUrl: map['avatarUrl'] as String?,
      playerType: map['playerType'] as String?,
      handedness: map['handedness'] as String?,
      typeName: map['typeName'] as String?,
    );
  }

  factory AppUserProfile.fromJson(String json) {
    return AppUserProfile.fromMap(jsonDecode(json) as Map<String, dynamic>);
  }
}
