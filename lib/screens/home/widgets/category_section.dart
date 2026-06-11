import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        "title": "Development",
        "icon": Icons.code,
        "color": Colors.blue,
      },
      {
        "title": "AI",
        "icon": Icons.smart_toy,
        "color": Colors.deepPurple,
      },
      {
        "title": "Marketing",
        "icon": Icons.campaign_outlined,
        "color": Colors.green,
      },
      {
        "title": "Business",
        "icon": Icons.business_center,
        "color": Colors.orange,
      },
      {
        "title": "Design",
        "icon": Icons.palette_outlined,
        "color": Colors.pink,
      },
      {
        "title": "Finance",
        "icon": Icons.account_balance_wallet,
        "color": Colors.teal,
      },
    ];

    return SizedBox(
      height: 115,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final category = categories[index];

          return InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () {},
            child: Container(
              width: 100,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        (category["color"] as Color)
                            .withValues(alpha: 0.12),
                    child: Icon(
                      category["icon"] as IconData,
                      color: category["color"] as Color,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    category["title"] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}