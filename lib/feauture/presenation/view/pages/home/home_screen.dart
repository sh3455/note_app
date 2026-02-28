import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:note_app/core/color/color_app.dart';
import 'package:note_app/feauture/presenation/view/pages/home/home_details.dart';
import 'package:note_app/feauture/presenation/view/widgets/custom_text_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  final Box notesBox = Hive.box('notes');

  bool isShowBottomSheet = false;
  int? editIndex;

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();

  void openBottomSheet() {
    scaffoldKey.currentState!
        .showBottomSheet(
          (context) => buildBottomSheet(),
    )
        .closed
        .then((value) {
      setState(() {
        isShowBottomSheet = false;
        editIndex = null;
      });
    });

    setState(() {
      isShowBottomSheet = true;
    });
  }

  void editNote(int index) {
    final oldData = notesBox.getAt(index) as Map;

    titleController.text = oldData['title'];
    contentController.text = oldData['content'];
    dateController.text = oldData['date'];
    timeController.text = oldData['time'];

    editIndex = index;
    openBottomSheet();
  }

  void saveNote() {
    if (titleController.text.isEmpty &&
        contentController.text.isEmpty) {
      Navigator.pop(context);
      return;
    }

    final data = {
      "title": titleController.text,
      "content": contentController.text,
      "date": dateController.text,
      "time": timeController.text,
    };

    if (editIndex == null) {
      notesBox.add(data);
    } else {
      notesBox.putAt(editIndex!, data);
    }

    titleController.clear();
    contentController.clear();
    dateController.clear();
    timeController.clear();

    Navigator.pop(context);
  }

  Widget buildBottomSheet() {
    return Container(
      height: 500,
      padding: const EdgeInsets.all(16),
      color: AppColor.backgroundColor,
      child: Column(
        children: [
          CustomTextField(
            controller: titleController,
            hintText: "Enter your notes",
            labelText: "Note Title",
          ),
          CustomTextField(
            controller: contentController,
            hintText: "Enter your Content",
            labelText: "Note Content",
            minLines: 5,
          ),
          CustomTextField(
            controller: dateController,
            hintText: "Date",
            labelText: "Date",
            icon: Icons.date_range,
            readOnly: true,
            onTap: () async {
              DateTime? pickDate = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2030),
              );
              if (pickDate != null) {
                dateController.text =
                "${pickDate.year}-${pickDate.month}-${pickDate.day}";
              }
            },
          ),
          CustomTextField(
            controller: timeController,
            icon: Icons.watch_later,
            hintText: "Time",
            labelText: "Time",
            readOnly: true,
            onTap: () async {
              final value = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (value != null) {
                timeController.text = value.format(context);
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.iconColor,
        title: const Text(
          "New Tasks",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
        ),
      ),
      body: HomeDetails(onEdit: editNote),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.iconColor,
        child: Icon(
          isShowBottomSheet ? Icons.check : Icons.add,
          color: Colors.black,
          size: 30,
        ),
        onPressed: () {
          if (!isShowBottomSheet) {
            openBottomSheet();
          } else {
            saveNote();
          }
        },
      ),
    );
  }
}