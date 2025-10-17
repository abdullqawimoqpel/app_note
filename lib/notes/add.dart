import 'dart:io';

import 'package:app_note/notes/view.dart';
import 'package:app_note/widget/custmButtom.dart';
import 'package:app_note/widget/textformfieldadd.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class AddNote extends StatefulWidget {
  final String docid;
  const AddNote({super.key, required this.docid});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController note = TextEditingController();

  bool isLoading = false;
  File? file;
  String? url;

  AddNotes(context) async {
    CollectionReference collectionnote = FirebaseFirestore.instance
        .collection('categorys')
        .doc(widget.docid)
        .collection("note");
    if (formState.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});
        DocumentReference response =
            await collectionnote.add({"note": note.text,"url":url ??"none"});
        Navigator.of(context).push(
          MaterialPageRoute(
              builder: (context) => NotesPage(categoryid: widget.docid)),
        );
      } catch (e) {
        isLoading = false;
        setState(() {});
        print(e);
      }
    }
  }

  getImage() async {
    final ImagePicker picker = ImagePicker();
// Pick an image.
// final XFile? imagegallery = await picker.pickImage(source: ImageSource.gallery);
// Capture a photo.
    final XFile? imagecamer =
        await picker.pickImage(source: ImageSource.camera);
    if (imagecamer != null) {
      file = File(imagecamer.path);

      var imagename = basename(imagecamer.path);
      var refStorage = FirebaseStorage.instance.ref("images").child(imagename);
      await refStorage.putFile(file!);
      url = await refStorage.getDownloadURL();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Notes'),
      ),
      body: Form(
        key: formState,
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(backgroundColor: Colors.blue),
              )
            : Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 25),
                    child: TextFormfieldWidgetAdd(
                        hintText: 'Enter note',
                        validator: (val) {
                          if (val == "") {
                            return 'Can not empty';
                          }
                        },
                        mycontoller: note),
                  ),
                  CustmButtomUploadingImage(
                    title: "Uploading Image",
                    isSelect: url == null ? false : true,
                    onPressed: () async {
                      await getImage();
                    },
                  ),
                  SizedBox(height: 20,),
                  CustmButtom(
                    title: "Add",
                    onPressed: () {
                      AddNotes(context);
                    },
                    color: Colors.orange,
                  )
                ],
              ),
      ),
    );
  }
}
