import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AdminAvatarUpload extends StatefulWidget {
  final Function(String base64Image) onImageSelected;

  const AdminAvatarUpload({super.key, required this.onImageSelected});

  @override
  State<AdminAvatarUpload> createState() => _AdminAvatarUploadState();
}

class _AdminAvatarUploadState extends State<AdminAvatarUpload> {
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
      maxWidth: 800,
    );

    if (picked != null) {
      final bytes = await picked.readAsBytes();
      final base64String = base64Encode(bytes);

      setState(() {
        _imageBytes = bytes;
      });

      widget.onImageSelected(base64String);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: _imageBytes != null
            ? Image.memory(_imageBytes!, fit: BoxFit.cover)
            : const Icon(Icons.person, size: 40),
      ),
    );
  }
}
