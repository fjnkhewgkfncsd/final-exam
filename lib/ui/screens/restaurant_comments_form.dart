import 'package:flutter/material.dart';
import '../../models/restaurant_comment.dart';

class RestaurantCommentModal extends StatefulWidget {
  const RestaurantCommentModal({super.key});

  @override
  State<RestaurantCommentModal> createState() =>
      _RestaurantCommentModalState();
}

class _RestaurantCommentModalState extends State<RestaurantCommentModal> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _textController = TextEditingController();

  int selected = 1;
  final List<int> rates = [0, 1, 2, 3, 4, 5];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'How was your dinner?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<int>(
              items: rates
                  .map(
                    (value) => DropdownMenuItem<int>(
                      value: value,
                      child: Text(value.toString()),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selected = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Rating',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: _textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Any Feedback',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter your feedback';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.pop(context,RestaurantComment(stars: selected, feedback: _textController.text));
                }
              },
              child: const Text('Comment'),
            ),
          ],
        ),
      ),
    );
  }
}
