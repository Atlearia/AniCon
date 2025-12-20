class Convention {
  const Convention({
    required this.name,
    required this.city,
    required this.region,
    required this.dates,
    required this.venue,
    required this.description,
    required this.tags,
    required this.headliners,
    required this.highlight,
    required this.attendance,
    required this.hotelNightsFrom,
  });

  final String name;
  final String city;
  final String region;
  final String dates;
  final String venue;
  final String description;
  final List<String> tags;
  final List<String> headliners;
  final String highlight;
  final int attendance;
  final int hotelNightsFrom;
}