import 'package:app_note/widget/custmButtom.dart';
import 'package:app_note/widget/custmloginos.dart';
import 'package:app_note/widget/textformfield.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUp extends StatefulWidget {
 const SignUp({super.key});
  _SignUpState createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  
  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formStatekey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Container(
        padding: const EdgeInsets.all(10),
        child: ListView(
          children: [
            Form(
              key: formStatekey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50,
                  ),
                  CustmLoginus(),
                  const Text(
                    "Register",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "Login to comtinuo using the app",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Name",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormfieldWidget(
                    hintText: 'Enter your name',
                    mycontoller: username,
                    validator: (val) {
                      if (val == "") {
                        return "can't to be empty";
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Email",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormfieldWidget(
                    hintText: "Enter your email",
                    mycontoller: email,
                    validator: (val) {
                      if (val == "") {
                        return "can't to be empty";
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Password",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormfieldWidget(
                    hintText: 'Enter password',
                    mycontoller: password,
                    validator: (val) {
                      if (val == "") {
                        return "can't to be empty";
                      }
                    },
                  ),
                  const SizedBox(
                    height: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            CustmButtom(
              title: 'SignUp',
              color: Colors.blue,
              onPressed: () async {
                if (formStatekey.currentState!.validate()) {
                  try {
                    final credential = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                      email: email.text,
                      password: password.text,
                    );
                    FirebaseAuth.instance.currentUser!.sendEmailVerification();
                    Navigator.of(context).pushReplacementNamed('login');
                  } on FirebaseAuthException catch (e) {
                    if (e.code == 'weak-password') {
                      print('=======The password provided is too weak.');
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.error,
                        animType: AnimType.rightSlide,
                        title: 'Error',
                        desc: 'The password provided is too weak.',
                      ).show();
                    } else if (e.code == 'email-already-in-use') {
                      print('=====The account already exists for that email.');
                      AwesomeDialog(
                        context: context,
                        dialogType: DialogType.error,
                        animType: AnimType.rightSlide,
                        title: 'Error',
                        desc: 'The account already exists for that email.',
                      )..show();
                    }
                  } catch (e) {
                    print(e);
                  }
                }
              },
            ),
            const SizedBox(
              height: 25,
            ),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    thickness: 0.7,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 10,
                  ),
                  child: Text(
                    "Login with",
                    style: TextStyle(color: Colors.black45),
                  ),
                ),
                Expanded(
                  child: Divider(
                    thickness: 0.7,
                    color: Colors.grey.withOpacity(0.5),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.facebook,
                    size: 40,
                    color: Colors.blue,
                  ),
                ),
                IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.email,
                      size: 40,
                      color: Colors.black,
                    )),
                IconButton(
                    onPressed: () async {},
                    icon: const Icon(
                      Icons.facebook,
                      size: 40,
                      color: Colors.blue,
                    ))
              ],
            ),
            const SizedBox(
              height: 25.0,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).pushNamed('login');
              },
              child: const Center(
                child: Text.rich(TextSpan(children: [
                  TextSpan(
                    text: " Have an account?",
                  ),
                  TextSpan(
                      text: "Login",
                      style: TextStyle(
                          color: Colors.blue, fontWeight: FontWeight.bold))
                ])),
              ),
            )
          ],
        ),
      )),
    );
  }
}
