class UserName {
  final String title;
  final String first;
  final String last;

  UserName({required this.title, required this.first, required this.last});

  factory UserName.fromMap(Map<String, dynamic> n) {
    return UserName(title: n['title'], first: n['first'], last: n['last']);
  }
}
