import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'add_user_bottom_sheet.dart';
import 'MyApp4.dart';
import 'contact_card.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "homescreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> _contacts = [];

  void _addContact(Contact contact) {
    setState(() {
      _contacts.add(contact);
    });
  }

  void _deleteContact(int index) {
    setState(() {
      _contacts.removeAt(index);
    });
  }

  void _deleteLastContact() {
    if (_contacts.isEmpty) return;
    setState(() {
      _contacts.removeLast();
    });
  }

  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddUserBottomSheet(
        onAddContact: _addContact,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff29384D),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 24, left: 26),
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/contacts/route_mini_logo.png",
                    width: 177,
                    height: 39,
                  ),
                ],
              ),
            ),
            Expanded(
              child: _contacts.isEmpty
                  ? _buildEmptyState()
                  : _buildContactsGrid(),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_contacts.isNotEmpty)
            FloatingActionButton(
              heroTag: 'delete_last',
              backgroundColor: const Color(0xffE05A4E),
              onPressed: _deleteLastContact,
              child:  Image.asset(
                'assets/images/contacts/delete.png',
                width: 24,
                height: 24,
                color: Colors.white,
              ),
            ),

          const SizedBox(height: 12),

          if (_contacts.length < 6)
            FloatingActionButton(
              heroTag: 'add_contact',
              backgroundColor: const Color(0xffF6E8C7),
              onPressed: _openAddSheet,
              child: const Icon(Icons.add, color: Colors.black),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 100, left: 16, right: 16),
          child: Lottie.asset('assets/animations/empty_list.json'),
        ),
        const Text(
          "There is No Contacts Added Here",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildContactsGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _contacts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        mainAxisExtent: 265.2,
      ),
      itemBuilder: (context, index) {
        final contact = _contacts[index];
        return ContactCard(
          contact: contact,
          onDelete: () => _deleteContact(index),
        );
      },
    );
  }
}