import 'package:flutter/material.dart';
class Stars_chip extends StatelessWidget {
  final double stars;
  const Stars_chip({
    super.key,
    required this.stars,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color : Colors.white
      ),
      child: Row(
        children : [
          Icon(Icons.star,size:15),
          Text(stars.toStringAsFixed(1))
        ]
      ),
    );
  }
}