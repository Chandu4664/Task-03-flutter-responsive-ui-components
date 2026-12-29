import 'package:flutter/material.dart';

class FeedItem {
  final String id;
  final String title;
  final String category;
  final String summary;
  final String details;
  final double rating;
  final String readTime;
  final Color accentColor;
  final IconData icon;

  const FeedItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.details,
    required this.rating,
    required this.readTime,
    required this.accentColor,
    required this.icon,
  });
}
