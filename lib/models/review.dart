class Review {
  const Review({
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.comment,
    required this.daysAgo,
  });

  final String author;
  final String avatarUrl;
  final double rating;
  final String comment;
  final int daysAgo;
}
