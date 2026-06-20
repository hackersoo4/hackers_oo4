class BiletQuestion {
  const BiletQuestion({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.imageUrl,
    required this.explanation,
  });

  factory BiletQuestion.fromJson(Map<String, dynamic> json) {
    return BiletQuestion(
      text: json['text'] as String? ?? '',
      options: (json['options'] as List<dynamic>? ?? const []).cast<String>(),
      correctIndex: json['correct_index'] as int? ?? 0,
      imageUrl: json['image_url'] as String?,
      explanation: json['explanation'] as String? ?? '',
    );
  }

  final String text;
  final List<String> options;
  final int correctIndex;
  final String? imageUrl;
  final String explanation;
}
