import 'package:api_test/model/user_dob.dart';
import 'package:api_test/model/user_location.dart';
import 'package:api_test/model/user_name.dart';
import 'package:api_test/model/user_picture.dart';

class User {
  final String gender;
  final String email;
  final String phone;
  final String nat;
  final String cell;
  final UserName name;
  final UserDob dob;
  final UserLocation location;
  final UserPicture picture;

  User({
    required this.gender,
    required this.email,
    required this.phone,
    required this.nat,
    required this.cell,
    required this.name,
    required this.dob,
    required this.location,
    required this.picture,
  });

  factory User.fromMap(Map<String, dynamic> e) {
    final name = UserName(
      title: e['name']['title'],
      first: e['name']['first'],
      last: e['name']['last'],
    );
    final date = e['dob']['date'];
    final dob = UserDob(date: DateTime.parse(date), age: e['dob']['age']);
    final picture = UserPicture.fromMap(e['picture']);
    final location = UserLocation.fromMap(e['location']);
    return User(
      gender: e['gender'],
      email: e["email"],
      nat: e["nat"],
      phone: e["phone"],
      cell: e["cell"],
      name: name,
      dob: dob,
      location: location,
      picture: picture,
    );
  }

  String get fullName {
    return '${name.title} ${name.first} ${name.last}';
  }
}
