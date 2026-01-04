import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(
              child: Image.asset("assets/images/9.jpeg", fit: BoxFit.contain,),
            ),
            title: const Text("Mevo Ange"),
            subtitle: const Text('Hello! How are you?'),
            trailing: const Text('12:00 PM'),
          )
        ],
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}