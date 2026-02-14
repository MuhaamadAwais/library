import 'dart:convert';

class Addmodelstd {
  String name;
  String semester;
  String session;
  int issuebooks;
  Addmodelstd({
    required this.name,
    required this.semester,
    required this.session,
    required this.issuebooks,
  });

  Addmodelstd copyWith({
    String? name,
    String? semester,
    String? session,
    int? issuebooks,
  }) {
    return Addmodelstd(
      name: name ?? this.name,
      semester: semester ?? this.semester,
      session: session ?? this.session,
      issuebooks: issuebooks ?? this.issuebooks,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'semester': semester,
      'session': session,
      'issuebooks': issuebooks,
    };
  }

  factory Addmodelstd.fromMap(Map<String, dynamic> map) {
    return Addmodelstd(
      name: map['name'] ?? '',
      semester: map['semester'] ?? '',
      session: map['session'] ?? '',
      issuebooks: map['issuebooks']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory Addmodelstd.fromJson(String source) =>
      Addmodelstd.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Addmodelstd(name: $name, semester: $semester, session: $session, issuebooks: $issuebooks)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Addmodelstd &&
        other.name == name &&
        other.semester == semester &&
        other.session == session &&
        other.issuebooks == issuebooks;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        semester.hashCode ^
        session.hashCode ^
        issuebooks.hashCode;
  }

  get imageUrl => null;
}
