import 'dart:io';

import 'package:app_note/notes/add.dart';
import 'package:app_note/notes/edit.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:path/path.dart';

class NotesPage extends StatefulWidget {
  final String categoryid;
  const NotesPage({super.key, required this.categoryid});

  State<StatefulWidget> createState() => NotesState();
}

class NotesState extends State<NotesPage> {
  List<QueryDocumentSnapshot> data = [];
  File? file;
  String? url;

  //
  bool isLoading = true;
  getData() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('categorys')
        .doc(widget.categoryid)
        .collection("note")
        .get();

    data.addAll(querySnapshot.docs);
    isLoading = false;
    setState(() {});
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => AddNote(docid: widget.categoryid)));
          },
          backgroundColor: Colors.orange,
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        appBar: AppBar(
          title: Text("Notes"),
          actions: [
            IconButton(
                onPressed: () async {
                  GoogleSignIn googleSignIn = GoogleSignIn();
                  googleSignIn.disconnect();
                  await FirebaseAuth.instance.signOut();
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('login', (route) => false);
                },
                icon: Icon(Icons.arrow_back))
          ],
        ),
        body: WillPopScope(
            child: isLoading == true
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : GridView.builder(
                    itemCount: data.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, mainAxisExtent: 160),
                    itemBuilder: (context, i) {
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => EditNote(
                                  notedocid: data[i].id,
                                  oldName: data[i]['note'],
                                  categorydocid: widget.categoryid)));
                        },
                        onLongPress: () {
                          AwesomeDialog(
                              context: context,
                              dialogType: DialogType.warning,
                              animType: AnimType.rightSlide,
                              title: 'Error',
                              desc: 'هل انت متاكد من انك تريد الحذف',
                              btnCancelText: "Cancel",
                              btnOkText: "حذف",
                              btnCancelOnPress: () {},
                              btnOkOnPress: () async {
                                await FirebaseFirestore.instance
                                    .collection('categorys')
                                    .doc(widget.categoryid)
                                    .collection("note")
                                    .doc(data[i].id)
                                    .delete();

                                if (data[i]['url'] != "none") {
                                  FirebaseStorage.instance
                                      .refFromURL(data[i]['url'])
                                      .delete();
                                }
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => NotesPage(
                                        categoryid: widget.categoryid)));

                                print("ok");
                              }).show();
                        },
                        child: Card(
                          child: Container(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Text("${data[i]['note']}"),
                                SizedBox(height: 20,),
                                if (data[i]['url'] != "none")
                                  Image.network(
                                    data[i]['url'],
                                    height: 70,
                                    
                                  )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
            onWillPop: () {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('homepage', (route) => false);
              return Future.value(false);
            }));
  }
}
