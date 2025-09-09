class UserLocation {
  final String city;
  final String state;
  final String country;
  final String postcode;
  final LocationStreet street;
  final LocationCoordinates coordinates;
  final LocationTimezone timezone;

  UserLocation({required this.city, required this.state, required this.country, required this.postcode, required this.street, required this.coordinates, required this.timezone});

  factory UserLocation.fromMap(Map<String, dynamic> l){
    final coordinates = LocationCoordinates(
      latitude: l['coordinates']['latitude'],
      longitude: l['coordinates']['longitude'],
    );
    final street = LocationStreet(
      number: l['street']['number'],
      name: l['street']['name'],
    );

    final timezone = LocationTimezone(
      offset: l ['timezone']['offset'],
      description:l['timezone']['description'],
    );

    return UserLocation(
      city: l['city'],
      state: l['state'],
      country: l['country'],
      postcode: l['postcode'].toString(),
      street: street,
      coordinates: coordinates,
      timezone: timezone,
    );
  }
}

class LocationStreet {
  final int number;
  final String name;

  LocationStreet({required this.number, required this.name});
}

class LocationCoordinates {
  final String latitude;
  final String longitude;

  LocationCoordinates({required this.latitude, required this.longitude});
}

class LocationTimezone {
  final String offset;
  final String description;

  LocationTimezone({required this.offset, required this.description});
}
