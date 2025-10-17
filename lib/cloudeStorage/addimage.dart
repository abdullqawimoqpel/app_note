import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class AddImagePicker extends StatefulWidget {
  @override
  AddImagePickerState createState() => AddImagePickerState();
}

class AddImagePickerState extends State<AddImagePicker> {
  File? file;
  String? url;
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
      var refStorage = FirebaseStorage.instance.ref("images/ $imagename");
      await refStorage.putFile(file!);
      url = await refStorage.getDownloadURL();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Picker")),
      body: Container(
        child: Column(
          children: [
            MaterialButton(
              onPressed: () async {
                await getImage();
              },
              child: Text("Gat Image Picker"),
            ),
            if (url != null) 
            Image.network(url!,width: 100,height: 100,fit: BoxFit.fill,),
          ],
        ),
      ),
    );
  }
}
