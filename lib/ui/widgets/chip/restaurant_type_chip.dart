// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';

class RestaurantType extends StatelessWidget {
  final Color color;
  final String type;
  const RestaurantType({
    super.key,
    required this.type,
    required this.color
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration:  BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5)
      ),
      child: Text(
        type
      )
    );
  }
}