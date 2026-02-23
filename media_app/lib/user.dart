/// dito naka define yung data kada user sa app
class User {
  final String name;
  final String profileImage;
  final bool verified;

///dito po yung blue check sa right side ng user
  User({
    required this.name,
    required this.profileImage,
    this.verified = false,
  });
}