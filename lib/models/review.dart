import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class Review {
  Review({
    required this.id,
    required this.clientName,
    required this.clientAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as String,
      clientName: json['clientName'] as String,
      clientAvatar: json['clientAvatar'] as String,
      rating: (json['rating'] as num).toDouble(),
      comment: json['comment'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }

  final String id;

  final String clientName;

  final String clientAvatar;

  final double rating;

  final String comment;

  final DateTime date;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientName': clientName,
      'clientAvatar': clientAvatar,
      'rating': rating,
      'comment': comment,
      'date': date.toIso8601String(),
    };
  }
}
