class VoteResultModel {
  final String name;
  final String party;
  final int voteCount;

  VoteResultModel({
    required this.name,
    required this.party,
    required this.voteCount,
  });

  factory VoteResultModel.fromJson(Map<String, dynamic> json) {
    return VoteResultModel(
      name: json['name'] ?? '',
      party: json['party'] ?? '',
      voteCount: json['voteCount'] ?? 0,
    );
  }
}
