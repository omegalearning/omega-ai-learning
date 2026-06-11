import 'package:flutter/material.dart';

class InstructorCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final String image;

  const InstructorCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(image),
      ),
      title: Text(name),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.school),
    );
  }
}