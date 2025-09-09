import 'dart:convert';

import 'package:api_test/model/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Screeen2 extends StatefulWidget {
  const Screeen2({super.key});

  @override
  State<Screeen2> createState() => _Screeen2State();
}

class _Screeen2State extends State<Screeen2> {
  List<User> users = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text(
          'Fetch Data',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchUsers,
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          final email = user.email;
          final name = user.name.first;
          final phone = user.phone;
          final color = user.gender == 'male'
              ? Colors.blueAccent
              : Colors.purpleAccent;
          return ListTile(
            title: Text(name, style: TextStyle(color: color)),
            subtitle: Text(phone),
          );
        },
      ),
    );
  }

  Future<void> fetchUsers() async {
    print('called');
    final url = 'https://randomuser.me/api/?results=20';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final body = response.body;
    final json = jsonDecode(body);
    final results = json['results'] as List<dynamic>;
    final transformed = results.map((e) {
      final name = UserName(
        title: e['name']['title'],
        first: e['name']['first'],
        last: e['name']['last'],
      );
      return User(
        gender: e['gender'],
        email: e["email"],
        nat: e["nat"],
        phone: e["phone"],
        cell: e["cell"],
        name: name,
      );
    }).toList();

    setState(() {
      users = transformed;
    });
    print('Fetch Successfully');
  }
}
