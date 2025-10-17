import 'package:flutter/material.dart';

class AddNotes extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _AddNotesState();
}

class _AddNotesState extends State<AddNotes> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Note"),
      ),
      body: Container(
        child: Column(
          children: [
            Form(
              child: Column(
                children: [
                  TextFormField(
                    maxLength: 30,
                    maxLines: 1,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Title Note",
                      prefixIcon: Icon(Icons.note),
                    ),
                  ),
                  TextFormField(
                    maxLength: 200,
                    minLines: 1,
                    maxLines: 3,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: "Note",
                        prefixIcon: Icon(Icons.note)),
                  ),
                  MaterialButton(
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {
                      ShowButtonSheet();
                    },
                    child: Text("Add Image for Note"),
                  ),
                  MaterialButton(
                    padding:
                        EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                    color: Colors.blue,
                    textColor: Colors.white,
                    onPressed: () {},
                    child: Text(
                      "Add Note",
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  ShowButtonSheet() {
    return showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(10),
            height: 170,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Plase Choose Image",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                InkWell(
                    onTap: () {},
                    child: Container(
                        padding: EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Icon(
                              Icons.photo,
                              size: 30,
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            Text(
                              "From Gallery",
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ))),
                InkWell(
                    onTap: () {},
                    child: Container(
                        child: Row(
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 30,
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Text(
                          "From Camera",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ))),
              ],
            ),
          );
        });
  }
}
