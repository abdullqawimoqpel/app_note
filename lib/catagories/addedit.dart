import 'package:app_note/widget/custmButtom.dart';
import 'package:app_note/widget/textformfieldadd.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditCategory extends StatefulWidget {
  final String docId;
  final String oldName;
  const EditCategory({super.key, required this.docId, required this.oldName});

  @override
  State<EditCategory> createState() => _EditCategoryState();
}

class _EditCategoryState extends State<EditCategory> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();

  CollectionReference categorys =
      FirebaseFirestore.instance.collection('categorys');
  bool isLoading = false;

  EditCategory() async {
    if (formState.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});
        await categorys.doc(widget.docId).update({
          'name': name.text,
          // 'id':FirebaseAuth.instance.currentUser!.uid
        });
        Navigator.of(context)
            .pushNamedAndRemoveUntil('homepage', (route) => false);
      } catch (e) {
        isLoading = false;
        setState(() {});
        print(e);
      }
    }
  }

  @override
  void initState() {
   
    name.text = widget.oldName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Category'),
      ),
      body: Form(
        key: formState,
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(backgroundColor: Colors.blue),
              )
            : Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
                    child: TextFormfieldWidgetAdd(
                        hintText: 'Enter Name',
                        validator: (val) {
                          if (val == "") {
                            return 'Can not empty';
                          }
                        },
                        mycontoller: name),
                  ),
                  CustmButtom(
                    title: "Save",
                    onPressed: () {
                      // addUser();
                      EditCategory();
                    },
                    color: Colors.orange,
                  )
                ],
              ),
      ),
    );
  }
}
