import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class PhotoInput extends StatefulWidget {
  const PhotoInput({super.key, required this.onImagesChanged});

  final void Function(List<String> paths) onImagesChanged;

  @override
  PhotoInputState createState() => PhotoInputState();
}

class PhotoInputState extends State<PhotoInput> {
  final List<File> _imageFiles = [];

  void clear() {
    setState(() {
      _imageFiles.clear();
    });

    widget.onImagesChanged([]);
  }

  Future<void> _pickImage(ImageSource source) async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: source,
      imageQuality: 50,
      maxWidth: 600,
    );

    if (pickedImage == null) {
      return;
    }

    final appDir = await getApplicationDocumentsDirectory();
    final filename = const Uuid().v4();
    final savedImage = await File(
      pickedImage.path,
    ).copy('${appDir.path}/$filename.jpg');

    setState(() {
      _imageFiles.add(savedImage);
    });

    widget.onImagesChanged(_imageFiles.map((file) => file.path).toList());
  }

  Future<void> _removeImage(int index) async {
    final fileToDelete = _imageFiles[index];

    setState(() {
      _imageFiles.removeAt(index);
    });

    widget.onImagesChanged(_imageFiles.map((file) => file.path).toList());

    // Delete the file from storage
    try {
      await fileToDelete.delete();
    } catch (e) {
      debugPrint('Failed to delete file: $e');
    }
  }

  void _showImageSourceActionSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _imageFiles.length + 1,
            itemBuilder: (context, index) {
              if (index == _imageFiles.length) {
                // The "Add Photo" button
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: _showImageSourceActionSheet,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.add_a_photo,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                );
              }

              // Display the image with a remove button
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        _imageFiles[index],
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: -10,
                      right: -10,
                      child: IconButton(
                        icon: const Icon(
                          Icons.remove_circle,
                          color: Colors.red,
                        ),
                        onPressed: () => _removeImage(index),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
