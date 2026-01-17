import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_note_app/screens/home_screen.dart';
import 'package:smart_note_app/services/database_helper.dart';

import '../models/note_model.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Note? note;
  const AddEditNoteScreen({super.key, this.note});

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
final _formKey = GlobalKey<FormState>();
final _titleController = TextEditingController();
final _contentController = TextEditingController();
final DatabaseHelper  _databaseHelper = DatabaseHelper();
Color _selectedColor = Colors.amber;
final List<Color> _colors = [
  Colors.amber,
  Colors.purpleAccent,
  Colors.blue,
  Colors.red,
  Colors.greenAccent,
  Colors.grey,
  Colors.amber,
  Colors.green,
];

@override
  void initState() {
    super.initState();
    if(widget.note != null){
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      _selectedColor = Color(int.parse(widget.note!.color));
    }
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(widget.note == null ? 'Add Note' : "Edit Note"),
      ),
      body: Form(
        key: _formKey,
          child: Column(
            children: [
              Padding(
                  padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFormField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: "Title Here",
                        label: Text("Title"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return "Pleae enter a title";
                        };
                        return null;
                      },
                    ),
                    SizedBox(height: 16,),
                    TextFormField(
                      controller: _contentController,
                      decoration: InputDecoration(
                        hintText: "Descriptions Here",
                        label: Text("Description"),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      maxLines: 10,
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return "Pleae enter a content";
                        };
                        return null;
                      },
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _colors.map((color) {
                            return GestureDetector(
                              onTap: () => setState(() => _selectedColor = color),
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _selectedColor == color ? Colors.black : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: (){
                       _saveNote();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                      },
                      child: Card(
                        elevation: 15,
                        child: Container(
                          height: 50,
                          // margin: EdgeInsets.all(20),
                          // padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.save_alt,color: Colors.green,),
                                SizedBox(width: 10,),
                                Text("Save Note"
                                  ,style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),

                                                          ),
                              ],
                            ),

                        ),
                      ),
                    )
                    )
                  ],
                ),
              ),
            ],
          )),

    );
  }
  Future<void> _saveNote() async {
    if (_formKey.currentState!.validate()) {
      final note = Note(
        id: widget.note?.id,
        title: _titleController.text,
        content: _contentController.text,
        color: _selectedColor.value.toString(),
        dateTime: DateTime.now().toString(),

      ); //Note
      if (widget.note == null) {
        await _databaseHelper.insertNote(note);
      } else {
        await _databaseHelper.updateNote(note);
      }
    }
  }
}
