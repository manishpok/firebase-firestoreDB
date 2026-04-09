import 'package:flutter/material.dart';

class MyListTile extends StatelessWidget {
  final String text;
  final void Function()? editHabit;
  final void Function()? deleteHabit;
  const MyListTile({
    super.key,
    required this.text,
    required this.editHabit,
    required this.deleteHabit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(text),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            //edit button
            IconButton(onPressed: editHabit, icon: Icon(Icons.settings)),

            //delete button
            IconButton(onPressed: deleteHabit, icon: Icon(Icons.delete)),
          ],
        ),
      ),
    );
  }
}
