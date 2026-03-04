import 'package:flutter/material.dart';
import '../models/food.dart';

class DetailScreen extends StatelessWidget {
  final Food food;

  const DetailScreen({required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        actions: [Icon(Icons.more_vert)],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(food.image, height: 200),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Text(food.name,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text("\$${food.price}"),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceAround,
              children: [
                _buildInfo(Icons.access_time,
                    "${food.time} min"),
                _buildInfo(Icons.location_on,
                    "${food.distance} km"),
                _buildInfo(Icons.star,
                    food.rating.toString()),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
              textAlign: TextAlign.center,
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  SnackBar(
                    content:
                    Text("Checkout successful"),
                  ),
                );
              },
              child: Text("Checkout"),
              style: ElevatedButton.styleFrom(
                minimumSize:
                Size(double.infinity, 50),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}