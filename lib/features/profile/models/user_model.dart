/// User profile model
class UserProfile {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? profileImage;
  final DateTime? dateOfBirth;
  final String? gender;
  final DateTime createdAt;

  UserProfile({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.profileImage,
    this.dateOfBirth,
    this.gender,
    required this.createdAt,
  });
}
