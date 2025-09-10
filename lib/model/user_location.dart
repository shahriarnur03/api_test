class UserLocation {
  final String city;
  final String state;
  final String country;
  final String postcode;
  final LocationStreet street;
  final LocationCoordinates coordinates;
  final LocationTimezone timezone;

  UserLocation({
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.street,
    required this.coordinates,
    required this.timezone,
  });

  factory UserLocation.fromMap(Map<String, dynamic> l) {
    final coordinates = LocationCoordinates.fromMap(l['coordinates']);
    final street = LocationStreet.fromMap(l['street']);
    final timezone = LocationTimezone.fromMap(l['timezone']);
    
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

  factory LocationStreet.fromMap(Map<String, dynamic> s) {
    return LocationStreet(number: s['number'], name: s['name']);
  }
}

class LocationCoordinates {
  final String latitude;
  final String longitude;

  LocationCoordinates({required this.latitude, required this.longitude});

  factory LocationCoordinates.fromMap(Map<String, dynamic> c) {
    return LocationCoordinates(
      latitude: c['latitude'],
      longitude: c['longitude'],
    );
  }
}

class LocationTimezone {
  final String offset;
  final String description;

  LocationTimezone({required this.offset, required this.description});

  factory LocationTimezone.fromMap(Map<String, dynamic> t) {
    return LocationTimezone(offset: t['offset'], description: t['description']);
  }
}
