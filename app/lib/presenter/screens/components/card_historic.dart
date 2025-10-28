import 'package:app/domain/entities/activity.dart';
import 'package:flutter/material.dart';

class CardHistoric extends StatelessWidget {
  final Activity activity;
  final Function function;
  const CardHistoric({
    super.key,
    required this.activity,
    required this.function,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(activity.type),
      subtitle: Text(
        'Duration: ${activity.duration} mins, Note: ${activity.note}',
      ),
      leading: IconButton(
        onPressed: () async {
          function(activity);
        },
        icon: const Icon(Icons.delete),
      ),
    );
  }
}
