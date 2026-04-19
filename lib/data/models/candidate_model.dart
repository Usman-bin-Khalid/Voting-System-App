class CandidateModel {
  final String id;
  final String name;
  final String party;
  final int age;
  final int voteCount;

  CandidateModel({
    required this.id,
    required this.name,
    required this.party,
    required this.age,
    required this.voteCount,
  });

  factory CandidateModel.fromJson(Map<String, dynamic> json) {
    return CandidateModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      party: json['party'] ?? '',
      age: json['age'] ?? 0,
      voteCount: json['voteCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'party': party,
      'age': age,
      'voteCount': voteCount,
    };
  }
}
