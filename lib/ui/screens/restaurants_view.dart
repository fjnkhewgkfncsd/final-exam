import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/restaurant_title.dart';
class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isCheckboxTrue = false;

  List<Widget> listAllRestaurant(){
    if(isCheckboxTrue){
      final temp = widget.restaurants.where((restaurant) => restaurant.type.name == 'khmer');
      return temp.map((restaurant){
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: RestaurantTitle(restaurant: restaurant),
        );
    }).toList();
    }
    return widget.restaurants.map((restaurant){
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: RestaurantTitle(restaurant: restaurant),
        );
    }).toList();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child : ListView(
          children : [
            Row(
              children : [
                Checkbox(
                  value: isCheckboxTrue,
                  onChanged: (bool? value){
                    setState(() {
                      isCheckboxTrue = value!;
                    });
                  },
                ),
                Text("Show only Khmer restaurants"
                ),
              ]
            ),
            SizedBox(
              height:10
            ),
            ...listAllRestaurant()
          ]
        )
      ),
    );
  }
}
 