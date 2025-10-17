import 'package:app_note/auth/login.dart';
import 'package:app_note/auth/signup.dart';
import 'package:app_note/catagories/add.dart';
import 'package:app_note/cloudeStorage/addimage.dart';
import 'package:app_note/crud/addnotes.dart';
import 'package:app_note/filter.dart';
import 'package:app_note/firebase_options.dart';
import 'package:app_note/home/homepage.dart';
import 'package:app_note/notes/view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.

  print("Handling a background message: ${message.notification!.title}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  // await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  @override
  void initState() {
   

    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('++==============================User is currently signed out!');
      } else {
        print('==========================================User is signed in!');
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          appBarTheme: AppBarTheme(
              backgroundColor: Colors.grey[50],
              titleTextStyle: TextStyle(
                  color: Colors.orange,
                  fontSize: 17,
                  fontWeight: FontWeight.bold),
              iconTheme: IconThemeData(color: Colors.orange))),
      debugShowCheckedModeBanner: false,
      // ignore: prefer_const_constructors
       home: 
      // FilterFirestore(),
       (FirebaseAuth.instance.currentUser!=null && FirebaseAuth.instance.currentUser!.emailVerified) ?HomePage():Login(),
      routes: {
        "login": (context) => Login(),
        "signup": (context) => SignUp(),
        "homepage": (context) => HomePage(),
        "addcategory": (context) => AddCategory(),
        "addnotes": (context) => AddNotes(),
        "filterpage": (context) => FilterFirestore(),
      },
    );
  }}
