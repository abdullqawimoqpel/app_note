import 'package:app_note/notes/view.dart';
import 'package:app_note/widget/custmButtom.dart';
import 'package:app_note/widget/textformfieldadd.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class EditNote extends StatefulWidget {
  final String notedocid;
  final String oldName;
  final String categorydocid;
  const EditNote(
      {super.key,
      required this.notedocid,
      required this.oldName,
      required this.categorydocid});

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController note = TextEditingController();

  bool isLoading = false;

  EditNotes() async {
    FirebaseFirestore.instance
        .collection('categorys')
        .doc(widget.categorydocid)
        .collection("note")
        .doc(widget.notedocid)
        .update({"note": note.text});
    ;
    if (formState.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});

        Navigator.of(context).push(
          MaterialPageRoute(
              builder: (context) =>
                  NotesPage(categoryid: widget.categorydocid)),
        );
      } catch (e) {
        isLoading = false;
        setState(() {});
        print(e);
      }
    }
  }

  @override
  void initState() {
    
    super.initState();
    note.text = widget.oldName;
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edits Nodes'),
      ),
      body: Form(
        key: formState,
        child: isLoading
            ?const  Center(
                child: CircularProgressIndicator(backgroundColor: Colors.blue),
              )
            : Column(
                children: [
                  Container(
                    padding:const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                    child: TextFormfieldWidgetAdd(
                        hintText: "enter edit",
                        validator: (val) {
                          if (val == "") {
                            return 'Can not empty';
                          }
                        },
                        mycontoller: note),
                  ),
                  CustmButtom(
                    title: "Add",
                    onPressed: () {
                      // addUser();
                      EditNotes();
                    },
                    color: Colors.orange,
                  )
                ],
              ),
      ),
    );
  }
}
