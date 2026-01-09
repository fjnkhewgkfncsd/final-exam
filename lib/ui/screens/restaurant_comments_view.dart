// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import '../../models/restaurant_comment.dart';
import '../screens/restaurant_comments_form.dart';
class RestaurantCommentView extends StatefulWidget{
  final Restaurant restaurant;

  const RestaurantCommentView({super.key,required this.restaurant});

  @override
  State<RestaurantCommentView> createState() => RestaurantCommentViewState();
}

class RestaurantCommentViewState extends State<RestaurantCommentView>{

  Widget builder(BuildContext context,RestaurantComment restau ){
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5)
      ),
      child: ListTile(
        leading: Text(restau.feedback),
        trailing: Text(restau.stars.toString()),
      )
    );
  }

  void showCommentModal(BuildContext context) async {
  final result = await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => const RestaurantCommentModal(),
  );
}

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
        title: Text(widget.restaurant.name),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return GestureDetector(
              onTap: (){
                showCommentModal(context);
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(5)
                ),
                child:Icon(Icons.add,color:Colors.white)
              )
            );
          }
        ),
        body: Column(
          children : [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue
              ),
              child: Center(
                child:Column(
                  children: [
                    Text(widget.restaurant.name),
                    SizedBox(height:10),
                    Text(widget.restaurant.address),
                    SizedBox(height:10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RestaurantType(type: widget.restaurant.type.name, color: widget.restaurant.type.color),
                        SizedBox(width:10),
                        Stars_chip(stars: widget.restaurant.avarageRate)
                      ],
                    )
                  ],
                )
              )
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurant.restaurantComment.length,
                itemBuilder: (context, index) => builder(context,widget.restaurant.restaurantComment[index]),
              ),
            )
          ]
        )
      )
    );
  }
}
