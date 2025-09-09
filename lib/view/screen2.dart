import 'package:api_test/model/user.dart';
import 'package:api_test/services/user_api.dart';
import 'package:flutter/material.dart';

class Screeen2 extends StatefulWidget {
  const Screeen2({super.key});

  @override
  State<Screeen2> createState() => _Screeen2State();
}

class _Screeen2State extends State<Screeen2> {
  List<User> users = [];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    final response = await UserApi.fetchUsers();
    setState(() {
      users = response;
    });
  }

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
      // floatingActionButton: FloatingActionButton(
      //   onPressed: fetchUsers,
      //   child: Icon(Icons.add, color: Colors.black),
      // ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          final image = user.picture.thumbnail;
          final email = user.email;
          final name = user.fullName;
          final phone = user.phone;
          final location = user.location.country;
          final color = user.gender == 'male'
              ? Colors.blueAccent
              : Colors.purpleAccent;
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(image)),
            title: Text(name, style: TextStyle(color: color)),
            subtitle: Text(location),
          );
        },
      ),
    );
  }
}
