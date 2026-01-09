import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import './chip/stars_chip.dart';
import './chip/restaurant_type_chip.dart';
import '../screens/restaurant_comments_form.dart';
import '../screens/restaurant_comments_view.dart';
class RestaurantTitle extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantTitle({super.key,required this.restaurant});

  void toRestaurant(BuildContext context){
    Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) =>
        RestaurantCommentView(restaurant: restaurant),
  ),
);

  }
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return GestureDetector(
          onTap:(){
            toRestaurant(context);
          } ,
          child: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(8)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(restaurant.name),
                SizedBox(height:5),
                Row(
                    children : [
                      Container(
                        decoration: BoxDecoration(
                        ),
                        child: Stars_chip(stars: restaurant.avarageRate)
                      ),
                      SizedBox(width: 10,),
                      RestaurantType(color: restaurant.type.color,type:restaurant.type.name)
                    ]
                  ),
              ],
            ),
          ),
        );
      }
    );
  }
}

