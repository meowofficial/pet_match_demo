import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pet_match_demo/domain/core/entities/questions.dart';
import 'package:pet_match_demo/domain/core/value_objects/question_option.dart';

void main() {
  group('SingleChoiceQuestion Tests', () {
    late QuestionOption option1;
    late QuestionOption option2;
    late QuestionOption option3;
    late IList<QuestionOption> initialOptions;

    setUp(() {
      option1 = const QuestionOption(id: 1, title: 'Option 1', selected: false);
      option2 = const QuestionOption(id: 2, title: 'Option 2', selected: true);
      option3 = const QuestionOption(id: 3, title: 'Option 3', selected: false);

      initialOptions = [option1, option2, option3].toIList();
    });

    test('should successfully create snapshot with correct data', () {
      final question = SingleChoiceQuestion(
        id: 101,
        title: 'Select your favorite pet',
        options: initialOptions,
      );

      final snapshot = question.snapshot;

      expect(snapshot.id, 101);
      expect(snapshot.title, 'Select your favorite pet');
      expect(snapshot.options, initialOptions);
    });

    test('should select specified option and unselect all other options', () {
      final question = SingleChoiceQuestion(
        id: 101,
        title: 'Select your favorite pet',
        options: initialOptions,
      );

      expect(question.options.firstWhere((it) => it.id == 1).selected, false);
      expect(question.options.firstWhere((it) => it.id == 2).selected, true);
      expect(question.options.firstWhere((it) => it.id == 3).selected, false);

      question.selectOption(
        optionId: 1,
      );

      expect(question.options.firstWhere((it) => it.id == 1).selected, true);
      expect(question.options.firstWhere((it) => it.id == 2).selected, false);
      expect(question.options.firstWhere((it) => it.id == 3).selected, false);
    });

    test('should emit new snapshot via syncSnapshotStream after calling selectOption', () async {
      final question = SingleChoiceQuestion(
        id: 101,
        title: 'Select your favorite pet',
        options: initialOptions,
      );

      final expectStreamFuture = expectLater(
        question.syncSnapshotStream,
        emits(
          predicate<SingleChoiceQuestionSnapshot>((snapshot) {
            final targetOption = snapshot.options.firstWhere((it) => it.id == 3);

            final previouslySelectedOption = snapshot.options.firstWhere((it) => it.id == 2);

            return targetOption.selected == true && previouslySelectedOption.selected == false;
          }),
        ),
      );

      question.selectOption(
        optionId: 3,
      );

      await expectStreamFuture;
    });
  });
}
