import 'dart:convert';
import 'package:app_note/home/homepage.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class FilterFirestore extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _FilterFirestoreState();
}

class _FilterFirestoreState extends State<FilterFirestore> {
  getToken() async {
    String? myToken = await FirebaseMessaging.instance.getToken();
    print("===========================================================");
    print("MyTOKEN ");
    print(myToken);
    print("=================================================================");
  }

  myrequestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.data['type'] == 'chat') {
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => HomePage()));
      }
      print("Test Click");
    });
    getToken();
    myrequestPermission();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Got a message whilst in the foreground!');

      if (message.notification != null) {
        print('Message data: ${message.notification!.title}');
        print("Message data :${message.notification!.body}");
        print('Message also contained a notification: ${message.notification}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Notfacation"),
      ),
      body: Container(
        child: MaterialButton(
          onPressed: () async {
            await sendMessage("Hi Abdulqawi", "Welcome notfication");
          },
          child: Text("Send Massages"),
        ),
      ),
    );
  }
}

sendMessage(title, messages) async {
  var headersList = {
    'Accept': '*/*',
    'User-Agent': 'Thunder Client (https://www.thunderclient.com)',
    'Content-Type': 'application/json',
    'Authorization':
        'key=AAAAQrMwiC4:APA91bFxx9ylfnJv67V6GjuJi8ffhJQrQZW2SzAhIKTh5-GLW9YdLJ9_edFH2gHtFWYXSeTcxCOck5_r6ryph57slivZuO7m4BAnqcbKSWNljrCRvCb8K0fJYm3F2I17rV0wv5xwEydh'
  };
  var url = Uri.parse('https://fcm.googleapis.com/fcm/send');

  var body = {
    "to":
        "fhpCrM2uQmK-AlSMGrX0B0:APA91bEcfl8zCe9N7wogNyoYeKAmp2yKZzmAloRHE-pYrazlJayV2ccUh3DSO8BOcAlyW-S3mDEWM_sspGS4vQ-STGrmFvikVlrshayLKjc6tCEP0FPN2eqE7L04E0TMT0sdken6OCQ7",
    "notification": {"title": title, "body": messages}
  };

  var req = await http.Request('POST', url);
  req.headers.addAll(headersList);
  req.body = json.encode(body);

  var res = await req.send();
  final resBody = await res.stream.bytesToString();

  if (res.statusCode >= 200 && res.statusCode < 300) {
    print(resBody);
  } else {
    print(res.reasonPhrase);
  }
}
//   File? file;
//   List<QueryDocumentSnapshot> data = [];
//   final Stream<QuerySnapshot> usersStream =
//       FirebaseFirestore.instance.collection('user').snapshots();

// // Pick an image.
//   getImage() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);
// // Capture a photo.
//     final XFile? photo = await picker.pickImage(source: ImageSource.camera);
//     file = File(photo!.path);
//     setState(() {});
//   }

  // intiaData() async {
  //   CollectionReference users =
  //       await FirebaseFirestore.instance.collection("user");
  //   QuerySnapshot userdata = await users.get();
  //   userdata.docs.forEach((element) {
  //     data.add(element);
  //   });
  //   setState(() {});
  // }

  // @override
  // void initState() {
  //   // intiaData();
  //   super.initState();
  // }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: Text("Filter"),
  //     ),
  //     body: Container(
  //         child: StreamBuilder(
  //       stream: usersStream,
  //       builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
  //         if (snapshot.hasError) {
  //           return Text("Erorr");
  //         }
  //         if (snapshot.connectionState == ConnectionState.waiting) {
  //           return Text("Loading......");
  //         }
  //         return ListView.builder(
  //             itemCount: snapshot.data!.docs.length,
  //             itemBuilder: (context, i) {
  //               return InkWell(
  //                 onTap: () {
  //                   // Create a reference to the document the transaction will use
  //                   //Createareference to the document the transaction will use
  //                   DocumentReference documentReference = FirebaseFirestore
  //                       .instance
  //                       .collection('user')
  //                       .doc(snapshot.data!.docs[i].id);

  //                   FirebaseFirestore.instance
  //                       .runTransaction((transaction) async {
  //                     // Get the document
  //                     DocumentSnapshot snapshot =
  //                         await transaction.get(documentReference);
  //                     if (snapshot.exists) {
  //                       var snapshotData = snapshot.data();
  //                       if (snapshotData is Map<String, dynamic>) {
  //                         var mony = snapshotData['mony'] + 100;
  //                         transaction.update(documentReference, {
  //                           "mony": mony,
  //                         });
  //                       }
  //                     }
  //                   });
  //                   //  .then((value) {
  //                   //   Navigator.of(context).pushNamedAndRemoveUntil(
  //                   //       "filterpage", (route) => false);
  //                   // });
  //                 },
  //                 child: Card(
  //                   child: Column(
  //                     children: [
  //                       ListTile(
  //                         subtitle: Text(" ${snapshot.data!.docs[i]['age']}"),
  //                         title: Text(" ${snapshot.data!.docs[i]['username']}"),
  //                         trailing: Text("${snapshot.data!.docs[i]['mony']}"),
  //                       ),
  //                       MaterialButton(
  //                         onPressed: () async {
  //                          await getImage();
  //                         },
  //                         child: Text("Take ImageCamera"),
  //                       )
  //                     ],
  //                   ),
  //                 ),
  //               );
  //             });
  //       },
  //     )),
//     );
//   }
// }






          //         floatingActionButton: FloatingActionButton(
          // child: Icon(Icons.add),
          // onPressed: () {
          //   CollectionReference users =
          //       FirebaseFirestore.instance.collection('user');
          //   DocumentReference doc1 =
          //       FirebaseFirestore.instance.collection("user").doc("1");
          //   DocumentReference doc2 =
          //       FirebaseFirestore.instance.collection("user").doc('2');
          //   DocumentReference doc3 =
          //       FirebaseFirestore.instance.collection("user").doc('3');
          //   WriteBatch batch = FirebaseFirestore.instance.batch();
          //   batch.set(doc1, {
          //     "username": "Ali",
          //     "mony": 500,
          //     'age': 25,
          //     "phone": "6584309"
          //   });
          //   batch.set(doc2, {
          //     "username": "Khalied",
          //     "mony": 890,
          //     "age": 42,
          //     "phone": "55567543"
          //   });
          //   batch.set(doc3, {
          //     "username": "Mahummed Ali",
          //     "age": 56,
          //     "mony": 896,
          //     "phone": "9987654"
          //   });
          //   batch.commit();
          //    Navigator.of(context)
          //       .pushNamedAndRemoveUntil("filterpage", (route) => false);

          // })