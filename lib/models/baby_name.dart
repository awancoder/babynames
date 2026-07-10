class BabyName {
  final String id;
  final String name;
  final String meaning;
  final String meaning_en;
  final String origin;
  final String origin_en;
  final String gender; // 'male', 'female', 'neutral'

  BabyName({
    required this.id,
    required this.name,
    required this.meaning,
    required this.meaning_en,
    required this.origin,
    required this.origin_en,
    required this.gender,
  });
}
