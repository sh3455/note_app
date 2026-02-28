import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../../core/color/color_app.dart';

class HomeDetails extends StatelessWidget {
  HomeDetails({super.key, required this.onEdit});

  final Box notesBox = Hive.box('notes');
  final Function(int index) onEdit;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: notesBox.listenable(),
      builder: (context, Box box, _) {
        if (box.isEmpty) {
          return Center(
            child: Text(
              "No Notes Yet",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          itemCount: box.length,
          itemBuilder: (context, index) {
            var note = box.getAt(index) as Map;
            if ((note['title']).isEmpty && (note['content']).isEmpty) {
              return SizedBox.shrink();
            }

            return Card(
              margin: EdgeInsets.all(12),
              color: Color(0XffE5D8CD),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40.0,
                      backgroundColor: AppColor.iconColor,
                      child: Text(
                        note['time'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            note['title'],
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            note['content'],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            note['date'],
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.edit, color: AppColor.iconColor),
                      onPressed: () {
                        onEdit(index);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        box.deleteAt(index); // حذف مباشر
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}