import 'dart:convert';

class Addmanagemodel {
  int bookid;
  String booktitle;
  String Author;
  String Category;
  Addmanagemodel({
    required this.bookid,
    required this.booktitle,
    required this.Author,
    required this.Category,
  });

  Addmanagemodel copyWith({
    int? bookid,
    String? booktitle,
    String? Author,
    String? Category,
  }) {
    return Addmanagemodel(
      bookid: bookid ?? this.bookid,
      booktitle: booktitle ?? this.booktitle,
      Author: Author ?? this.Author,
      Category: Category ?? this.Category,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'bookid': bookid,
      'booktitle': booktitle,
      'Author': Author,
      'Category': Category,
    };
  }

  factory Addmanagemodel.fromMap(Map<String, dynamic> map) {
    return Addmanagemodel(
      bookid: map['bookid']?.toInt() ?? 0,
      booktitle: map['booktitle'] ?? '',
      Author: map['Author'] ?? '',
      Category: map['Category'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Addmanagemodel.fromJson(String source) =>
      Addmanagemodel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'Addmanagemodel(bookid: $bookid, booktitle: $booktitle, Author: $Author, Category: $Category)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Addmanagemodel &&
        other.bookid == bookid &&
        other.booktitle == booktitle &&
        other.Author == Author &&
        other.Category == Category;
  }

  @override
  int get hashCode {
    return bookid.hashCode ^
        booktitle.hashCode ^
        Author.hashCode ^
        Category.hashCode;
  }
}
