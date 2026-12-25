import 'package:flutter_test/flutter_test.dart';
import 'package:deutsche_lingo/question_repository.dart';

void main() {
  group('QuestionRepository Tests', () {
    final repository = QuestionRepository();

    test('getGermanQuestions returns 20 German questions', () {
      final questions = repository.getGermanQuestions();
      expect(questions.length, equals(20));
    });

    test('All questions contain valid German options and audio phrases', () {
      final questions = repository.getGermanQuestions();
      for (final q in questions) {
        expect(q.id, isPositive);
        expect(q.questionText, isNotEmpty);
        expect(q.options.length, equals(4));
        expect(q.correctAnswerIndex, greaterThanOrEqualTo(0));
        expect(q.correctAnswerIndex, lessThan(4));
        expect(q.audioPhrase, isNotEmpty);
        expect(q.questionType, isNotEmpty);
      }
    });

    test('Backward compatibility getQuestions returns German questions', () {
      final questions = repository.getQuestions();
      expect(questions.length, equals(20));
      expect(questions.first.questionTypeTranslation, contains('Universität'));
    });
  });
}
