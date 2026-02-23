class Post {
  final String id;
  final String url; // Dito mo ilalagay yung link ng Image o Video (.mp4)
  final String title;
  final String description;
  final bool isVideo;

  Post({
    required this.id,
    required this.url,
    required this.title,
    required this.description,
    this.isVideo = false, // Default ay false (image), i-set sa true kung video link
  });

}