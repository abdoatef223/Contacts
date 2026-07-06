import 'dart:io';

import 'package:flutter/material.dart';

import 'image_picker_card.dart';
import 'info_preview.dart';

class UserPreviewCard extends StatelessWidget {
  final File? image;

  final String name;
  final String email;
  final String phone;

  final VoidCallback onTap;

  const UserPreviewCard({
    super.key,
    required this.image,
    required this.name,
    required this.email,
    required this.phone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xffF6E8C7),
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ImagePickerCard(
            image: image,
            onTap: onTap,
          ),
          const SizedBox(width: 16),
          PreviewInfo(
            name: name,
            email: email,
            phone: phone,
          ),
        ],
      ),
    );
  }
}