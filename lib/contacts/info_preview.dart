import 'package:flutter/material.dart';

class PreviewInfo extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  const PreviewInfo({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  Widget divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 6),
      child: Divider(
        color: Color(0xffF6E8C7),
        thickness: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name.isEmpty ? "User Name" : name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xffF6E8C7),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            divider(),
            Text(
              email.isEmpty ? "example@email.com" : email,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            divider(),
            Text(
              phone.isEmpty ? "+20xxxxxxxxxx" : phone,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}