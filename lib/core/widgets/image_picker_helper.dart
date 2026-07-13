import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerHelper {
  static Future<File?> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  static void showImageSourceBottomSheet({
    required BuildContext context,
    required Function(File) onImagePicked,
  }) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('(Gallery)'),
                onTap: () async {
                  context.pop();
                  final file = await pickImage(ImageSource.gallery);
                  if (file != null) {
                    onImagePicked(file); 
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('(Camera)'),
                onTap: () async {
                  context.pop();
                  final file = await pickImage(ImageSource.camera);
                  if (file != null) {
                    onImagePicked(file); 
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
