import 'package:app_note/widget/custmButtom.dart';
import 'package:app_note/widget/textformfieldadd.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();

  // CollectionReference categorys =
  //     FirebaseFirestore.instance.collection('categorys');
  // Future<void> addUser() {
  //   // Call the user's CollectionReference to add a new user
  //   return categorys
  //       .add({
  //         "name": name.text,
  //       })
  //       .then((value) => print("User Added"))
  //       .catchError((error) => print("Failed to add user: $error"));
  // }
  CollectionReference categorys =
      FirebaseFirestore.instance.collection('categorys');
  bool isLoading = false;

  AddCategory() async {
    if (formState.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});
        DocumentReference response = await categorys.add(
            {"name": name.text, "id": FirebaseAuth.instance.currentUser!.uid});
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
                    title: "Add",
                    onPressed: () {
                      // addUser();
                      AddCategory();
                    },
                    color: Colors.orange,
                  )
                ],
              ),
      ),
    );
  }
}
