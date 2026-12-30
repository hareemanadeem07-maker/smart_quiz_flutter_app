class QuizLogic {
  static int score({
    required List<int> correctAnswers,
    required Map<int, int> answers,
  }) {
    int total = 0;

    answers.forEach((index, answer) {
      if (index >= 0 &&
          index < correctAnswers.length &&
          correctAnswers[index] == answer) {
        total++;
      }
    });

    return total;
  }

  static int wrongCount({
    required int answeredCount,
    required int score,
  }) {
    return answeredCount - score;
  }
}