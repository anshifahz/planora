class TouristPackage {
  final String title1;
  final String image1;
  final String description1;
  final int price1;
  final String accommodation1;
  final String sightseeing1;
  final String transportation1;

  TouristPackage({
    required this.title1,
    required this.image1,
    required this.description1,
    required this.price1,
    required this.accommodation1,
    required this.sightseeing1,
    required this.transportation1,
});

  static fromJson(package) {}
}
