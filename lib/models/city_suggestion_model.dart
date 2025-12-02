
class CitySuggestion {
  final String name;
  final String country;
  final double lat;
  final double lon;
  final String? state;

  CitySuggestion({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
    this.state,
  });

  factory CitySuggestion.fromJson(Map<String, dynamic> json) {
    return CitySuggestion(
      name: json['name'] ?? 'Unknown',
      country: json['country'] ?? 'Unknown',
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      state: json['state'],
    );
  }

  // A display name to show in the suggestions list
  String get displayName {
    if (state != null && state!.isNotEmpty) {
      return '$name, $state, $country';
    }
    return '$name, $country';
  }
}
