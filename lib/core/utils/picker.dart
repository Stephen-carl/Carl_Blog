// here is a function to pick images from the gallery or camera of the device

// store image in a file
import 'dart:io';

import 'package:image_picker/image_picker.dart';

Future<File?> pickImage() async {
  try {
    // get the picked Umage from source
    final xFile = await ImagePicker().pickImage(source: ImageSource.camera);
    if (xFile != null) {
      // convert the XFile from the path to File and return it
      return File(xFile.path);
    }
    return null;
  } catch (e) {
    // since the user might not pick an image
    return null;
  }
}
