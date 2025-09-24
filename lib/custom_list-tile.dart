import 'package:flutter/material.dart';

class CustomListTile extends StatefulWidget {
  const CustomListTile({super.key, required this.title, required this.icon});
  final String title;
  final IconData icon;
  

  @override
  State<CustomListTile> createState() => _CustomListTileState();
}

class _CustomListTileState extends State<CustomListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading:  Icon(widget.icon, color: Colors.deepPurple),
      title:  Text(widget.title),
     
      onTap: () {
        Navigator.pop(context); // Close the drawer
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ListTile tapped')),
        );
      },
    );
  }
}