class ModelMentor {
  final String category;
  final int exp;
  final String name;
  final String headline;
  final String jobs;
  final double score;
  final String avatar;

  const ModelMentor({
    required this.category,
    required this.exp,
    required this.name,
    required this.headline,
    required this.jobs,
    required this.score,
    required this.avatar,
  });

  factory ModelMentor.fromMap(Map<String, dynamic> map) {
    return ModelMentor(
      category: map['category'] ?? '',
      exp: map['exp'] ?? 0,
      name: map['name'] ?? '',
      headline: map['headline'] ?? '',
      jobs: map['jobs'] ?? '',
      score: (map['score'] ?? 0).toDouble(),
      avatar: map['avatar'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'category': category,
        'exp': exp,
        'name': name,
        'headline': headline,
        'jobs': jobs,
        'score': score,
        'avatar': avatar,
      };
}
