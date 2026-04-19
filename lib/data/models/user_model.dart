class UserModel {
  final String id;
  final String name;
  final int age;
  final String email;
  final String role;
  final String mobile;
  final String address;
  final double salary;
  final String username;
  final String cnic;
  final String profileImage;
  final bool isVoted;
  final String? votedForCandidate;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.email,
    required this.role,
    required this.mobile,
    required this.address,
    required this.salary,
    required this.username,
    required this.cnic,
    required this.profileImage,
    required this.isVoted,
    this.votedForCandidate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      age: json['age'] ?? 0,
      email: json['email'] ?? '',
      role: json['role'] ?? 'voter',
      mobile: json['mobile'] ?? '',
      address: json['address'] ?? '',
      salary: (json['salary'] ?? 0).toDouble(),
      username: json['username'] ?? '',
      cnic: json['cnic'] ?? '',
      profileImage: json['profileimage'] ?? '',
      isVoted: json['isVoted'] ?? false,
      votedForCandidate: json['votedForCandidate'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'age': age,
      'email': email,
      'role': role,
      'mobile': mobile,
      'address': address,
      'salary': salary,
      'username': username,
      'cnic': cnic,
      'profileimage': profileImage,
      'isVoted': isVoted,
      'votedForCandidate': votedForCandidate,
    };
  }
}
