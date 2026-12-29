import 'package:material_ui/material_ui.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
}

class ServiceProvider {
  const ServiceProvider({
    required this.id,
    required this.name,
    required this.role,
    required this.categoryId,
    required this.rating,
    required this.reviewCount,
    required this.location,
    required this.serviceAreas,
    required this.startingPrice,
    required this.badgeLabel,
    required this.experienceYears,
    required this.phone,
    this.about = '',
  });

  final String id;
  final String name;
  final String role;
  final String categoryId;
  final double rating;
  final int reviewCount;
  final String location;
  final String serviceAreas;
  final int startingPrice;
  final String badgeLabel;
  final int experienceYears;
  final String phone;
  final String about;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get formattedPrice => 'Rs. $startingPrice';
}
