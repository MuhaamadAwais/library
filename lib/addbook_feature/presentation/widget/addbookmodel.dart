import 'dart:convert';

class Addbookmodel {
  String imagepath;
  String title;
  String Author;
  String genre;
  int isbn;
  Addbookmodel({
    required this.imagepath,
    required this.title,
    required this.Author,
    required this.genre,
    required this.isbn,
  });

  Addbookmodel copyWith({
    String? imagepath,
    String? title,
    String? Author,
    String? genre,
    int? isbn,
  }) {
    return Addbookmodel(
      imagepath: imagepath ?? this.imagepath,
      title: title ?? this.title,
      Author: Author ?? this.Author,
      genre: genre ?? this.genre,
      isbn: isbn ?? this.isbn,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'imagepath': imagepath,
      'title': title,
      'Author': Author,
      'genre': genre,
      'isbn': isbn,
    };
  }

  factory Addbookmodel.fromMap(Map<String, dynamic> map) {
    return Addbookmodel(
      imagepath: map['imagepath'] ?? '',
      title: map['title'] ?? '',
      Author: map['Author'] ?? '',
      genre: map['genre'] ?? '',
      isbn: map['isbn']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory Addbookmodel.fromJson(String source) => Addbookmodel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Addbookmodel(imagepath: $imagepath, title: $title, Author: $Author, genre: $genre, isbn: $isbn)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Addbookmodel &&
      other.imagepath == imagepath &&
      other.title == title &&
      other.Author == Author &&
      other.genre == genre &&
      other.isbn == isbn;
  }

  @override
  int get hashCode {
    return imagepath.hashCode ^
      title.hashCode ^
      Author.hashCode ^
      genre.hashCode ^
      isbn.hashCode;
  }
}
