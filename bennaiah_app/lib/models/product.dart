import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final String subtitle;
  final String image;
  final IconData icon;
  final Color colorA;
  final Color colorB;

  const Category({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.image,
    required this.icon,
    required this.colorA,
    required this.colorB,
  });
}

class Product {
  final String id;
  final String name;
  final String categoryId;
  final String image;
  final double price;
  final double mrp;
  final String unit;
  final String description;
  final String? tag;
  final double rating;
  final bool bestSeller;
  final bool isNew;

  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.image,
    required this.price,
    required this.mrp,
    required this.unit,
    required this.description,
    this.tag,
    this.rating = 4.6,
    this.bestSeller = false,
    this.isNew = false,
  });

  int get discount =>
      mrp > price ? (((mrp - price) / mrp) * 100).round() : 0;
}

class HeroBanner {
  final String eyebrow;
  final String title;
  final String subtitle;
  final String image;
  final String categoryId;
  final Color colorA;
  final Color colorB;

  const HeroBanner({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.categoryId,
    required this.colorA,
    required this.colorB,
  });
}