/// Represents one lawyer loaded from the local sample JSON file.
class Lawyer {
  const Lawyer({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experienceYears,
    required this.bio,
    required this.initials,
  });

  final String id;
  final String name;
  final String specialty;
  final int experienceYears;
  final String bio;
  final String initials;

  factory Lawyer.fromJson(Map<String, dynamic> json) {
    return Lawyer(
      id: json['id'] as String,
      name: json['name'] as String,
      specialty: json['specialty'] as String,
      experienceYears: json['experienceYears'] as int,
      bio: json['bio'] as String,
      initials: json['initials'] as String,
    );
  }
}
