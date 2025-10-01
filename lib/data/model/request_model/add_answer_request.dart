class AddAnswerRequest {
  final String accomplish;
  final String goal;
  final String commit;

  AddAnswerRequest({
    required this.accomplish,
    required this.goal,
    required this.commit,
  });

  Map<String, dynamic> toJson() => {
    'accomplish': accomplish,
    'goal': goal,
    'commit': commit,
  };
}
