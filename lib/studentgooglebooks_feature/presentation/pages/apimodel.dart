class Apimodel {
  final String title;
  final String author;
  final String thumbnail;
  final String previewLink;

  Apimodel({
    required this.title,
    required this.author,
    required this.thumbnail,
    required this.previewLink,
  });

  factory Apimodel.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};

    return Apimodel(
      title: volumeInfo['title'] ?? "No Title",
      author: volumeInfo['authors'] != null
          ? volumeInfo['authors'][0]
          : "Unknown Author",
      thumbnail: volumeInfo['imageLinks'] != null
          ? volumeInfo['imageLinks']['thumbnail'] ?? ""
          : "",
      previewLink: volumeInfo['previewLink'] ?? "",
    );
  }
}
