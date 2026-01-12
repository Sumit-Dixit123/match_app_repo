

class UserModel{
  final int id;
  final String name;
  final int age;
  final String image;
  final String bio;
  final List<String> interests;
  bool isLike;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.image,
    required this.bio,
    required this.interests,
    required this.isLike
  });
}