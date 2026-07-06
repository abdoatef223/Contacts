import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'MyApp4.dart';
import 'custom_buttons.dart';
import 'custom_text_field.dart';
import 'user_preview_card.dart';

class AddUserBottomSheet extends StatefulWidget {
  final ValueChanged<Contact> onAddContact;

  const AddUserBottomSheet({
    super.key,
    required this.onAddContact,
  });

  @override
  State<AddUserBottomSheet> createState() => _AddUserBottomSheetState();
}

class _AddUserBottomSheetState extends State<AddUserBottomSheet> {

  File? _selectedImage;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _nameController.addListener(_refreshPreview);
    _emailController.addListener(_refreshPreview);
    _phoneController.addListener(_refreshPreview);
  }

  void _refreshPreview() {
    setState(() {});
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();

    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
      });
    }
  }

  void _submit() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();

    if (_selectedImage == null ||
        name.isEmpty ||
        email.isEmpty ||
        phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields."),
        ),
      );
      return;
    }

    final contact = Contact(
      image: _selectedImage!,
      name: name,
      email: email,
      phone: phone,
    );

    widget.onAddContact(contact);

    Navigator.pop(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: const BoxDecoration(
        color: Color(0xff29384D),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              UserPreviewCard(
                image: _selectedImage,
                name: _nameController.text,
                email: _emailController.text,
                phone: _phoneController.text,
                onTap: _pickImage,
              ),

              const SizedBox(height: 24),

              CustomTextField(
                controller: _nameController,
                hint: "Enter User Name",
              ),

              const SizedBox(height: 16),

              CustomTextField(
                controller: _emailController,
                hint: "Enter User Email",
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              CustomTextField(
                controller: _phoneController,
                hint: "Enter User Phone",
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 24),

              CustomButton(
                title: "Enter User",
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}