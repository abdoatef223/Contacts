import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ImagePickerCard extends StatelessWidget {
  final File? image;
  final VoidCallback onTap;

  const ImagePickerCard({
    super.key,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xffF6E8C7),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: image == null
              ? Padding(
            padding: const EdgeInsets.all(10),
            child: Lottie.asset(
              "assets/animations/image_picker.json",
              repeat: true,
              fit: BoxFit.contain,
            ),
          )
              : Image.file(
            image!,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}