import 'package:flutter/material.dart';

class CoursePriceChip extends StatelessWidget {
  final double price;

  const CoursePriceChip({
    super.key,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(
        Icons.currency_rupee,
        size: 18,
      ),
      label: Text(
        price.toStringAsFixed(0),
      ),
    );
  }
}