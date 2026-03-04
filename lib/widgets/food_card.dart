import 'package:flutter/material.dart';
import '../models/food.dart';

class FoodCard extends StatelessWidget {
  final Food food;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const FoodCard({
    required this.food,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(child: Image.asset(food.image)),
            SizedBox(height: 8),
            Text(food.name,
                style: TextStyle(
                    fontWeight: FontWeight.bold)),
            Text("\$${food.price.toStringAsFixed(2)}"),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, size: 16),
                    SizedBox(width: 4),
                    Text(food.rating.toString()),
                  ],
                ),
                IconButton(
                  onPressed: onAdd,
                  icon:
                  Icon(Icons.add_circle_outline),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}