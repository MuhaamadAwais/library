import 'dart:convert';

class Issuemodel {
  String image;
  String bookname;
  String bookAuthor;
  bool issued;
  Issuemodel({
    required this.image,
    required this.bookname,
    required this.bookAuthor,
    required this.issued,
  });
  

  Issuemodel copyWith({
    String? image,
    String? bookname,
    String? bookAuthor,
    bool? issued,
  }) {
    return Issuemodel(
      image: image ?? this.image,
      bookname: bookname ?? this.bookname,
      bookAuthor: bookAuthor ?? this.bookAuthor,
      issued: issued ?? this.issued,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'image': image,
      'bookname': bookname,
      'bookAuthor': bookAuthor,
      'issued': issued,
    };
  }

  factory Issuemodel.fromMap(Map<String, dynamic> map) {
    return Issuemodel(
      image: map['image'] ?? '',
      bookname: map['bookname'] ?? '',
      bookAuthor: map['bookAuthor'] ?? '',
      issued: map['issued'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory Issuemodel.fromJson(String source) => Issuemodel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Issuemodel(image: $image, bookname: $bookname, bookAuthor: $bookAuthor, issued: $issued)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Issuemodel &&
      other.image == image &&
      other.bookname == bookname &&
      other.bookAuthor == bookAuthor &&
      other.issued == issued;
  }

  @override
  int get hashCode {
    return image.hashCode ^
      bookname.hashCode ^
      bookAuthor.hashCode ^
      issued.hashCode;
  }
}
