import 'package:autonode_1/models/review.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class Specialist {
  Specialist({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.projects,
    required this.minRate,
    required this.maxRate,
    required this.avatar,
    required this.bio,
    required this.skills,
    required this.clientsServed,
    required this.reviews,
  });

  factory Specialist.fromJson(Map<String, dynamic> json) {
    return Specialist(
      id: json['id'] as String,
      name: json['name'] as String,
      specialty: json['specialty'] as String,
      rating: (json['rating'] as num).toDouble(),
      projects: json['projects'] as int,
      minRate: json['minRate'] as int,
      maxRate: json['maxRate'] as int,
      avatar: json['avatar'] as String,
      bio: json['bio'] as String? ?? '',
      skills:
          (json['skills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      clientsServed: json['clientsServed'] as int? ?? 0,
      reviews:
          (json['reviews'] as List<dynamic>?)
              ?.map((e) => Review.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  final String id;

  final String name;

  final String specialty;

  final double rating;

  final int projects;

  final int minRate;

  final int maxRate;

  final String avatar;

  final String bio;

  final List<String> skills;

  final int clientsServed;

  final List<Review> reviews;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'rating': rating,
      'projects': projects,
      'minRate': minRate,
      'maxRate': maxRate,
      'avatar': avatar,
      'bio': bio,
      'skills': skills,
      'clientsServed': clientsServed,
      'reviews': reviews.map((r) => r.toJson()).toList(),
    };
  }
}
