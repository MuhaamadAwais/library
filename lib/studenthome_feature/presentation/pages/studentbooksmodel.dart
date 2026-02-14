import 'dart:convert';

class Studentbooksmodel {
  String bookimagepath;
  String name;
  Studentbooksmodel({required this.bookimagepath, required this.name});

  Studentbooksmodel copyWith({String? bookimagepath, String? name}) {
    return Studentbooksmodel(
      bookimagepath: bookimagepath ?? this.bookimagepath,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return {'bookimagepath': bookimagepath, 'name': name};
  }

  factory Studentbooksmodel.fromMap(Map<String, dynamic> map) {
    return Studentbooksmodel(
      bookimagepath: map['bookimagepath'] ?? '',
      name: map['name'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Studentbooksmodel.fromJson(String source) =>
      Studentbooksmodel.fromMap(json.decode(source));

  @override
  String toString() =>
      'Studentbooksmodel(bookimagepath: $bookimagepath, name: $name)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Studentbooksmodel &&
        other.bookimagepath == bookimagepath &&
        other.name == name;
  }

  @override
  int get hashCode => bookimagepath.hashCode ^ name.hashCode;
}
