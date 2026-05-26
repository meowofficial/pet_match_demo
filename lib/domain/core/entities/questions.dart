import 'package:equatable/equatable.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../value_objects/question_option.dart';
import 'base_entity.dart';
import 'entity.dart';

sealed class Question<S extends QuestionSnapshot> implements Entity<S> {
  int get id;

  String get title;
}

sealed class QuestionSnapshot {
  int get id;

  String get title;
}

class SingleChoiceQuestion extends BaseEntity<SingleChoiceQuestionSnapshot>
    implements Question<SingleChoiceQuestionSnapshot> {
  SingleChoiceQuestion({
    required int id,
    required String title,
    required IList<QuestionOption> options,
  }) : _id = id,
       _title = title,
       _options = options;

  final int _id;
  final String _title;
  IList<QuestionOption> _options;

  @override
  int get id => _id;

  @override
  String get title => _title;

  IList<QuestionOption> get options => _options;

  @override
  SingleChoiceQuestionSnapshot get snapshot {
    return SingleChoiceQuestionSnapshot(
      id: _id,
      title: _title,
      options: _options,
    );
  }

  void selectOption({
    required int optionId,
  }) {
    _options = _options.map((it) {
      return it.copyWith(
        selected: () => it.id == optionId,
      );
    }).toIList();

    emitUpdate();
  }
}

class SingleChoiceQuestionSnapshot with EquatableMixin implements QuestionSnapshot {
  const SingleChoiceQuestionSnapshot({
    required this.id,
    required this.title,
    required this.options,
  });

  @override
  final int id;

  @override
  final String title;

  final IList<QuestionOption> options;

  @override
  List<Object?> get props {
    return [
      id,
      title,
      options,
    ];
  }
}

class MultipleChoiceQuestion extends BaseEntity<MultipleChoiceQuestionSnapshot>
    implements Question<MultipleChoiceQuestionSnapshot> {
  MultipleChoiceQuestion({
    required int id,
    required String title,
    required IList<QuestionOption> options,
  }) : _id = id,
       _title = title,
       _options = options;

  final int _id;
  final String _title;
  IList<QuestionOption> _options;

  @override
  int get id => _id;

  @override
  String get title => _title;

  IList<QuestionOption> get options => _options;

  @override
  MultipleChoiceQuestionSnapshot get snapshot {
    return MultipleChoiceQuestionSnapshot(
      id: _id,
      title: _title,
      options: _options,
    );
  }

  void changeOptionSelection({
    required int optionId,
    required bool selected,
  }) {
    final index = _options.indexWhere((it) => it.id == optionId);

    final option = _options[index].copyWith(
      selected: () => selected,
    );

    _options = _options.replace(index, option);

    emitUpdate();
  }
}

class MultipleChoiceQuestionSnapshot with EquatableMixin implements QuestionSnapshot {
  const MultipleChoiceQuestionSnapshot({
    required this.id,
    required this.title,
    required this.options,
  });

  @override
  final int id;

  @override
  final String title;

  final IList<QuestionOption> options;

  @override
  List<Object?> get props {
    return [
      id,
      title,
      options,
    ];
  }
}

class DynamicOptionQuestion extends BaseEntity<DynamicOptionQuestionSnapshot>
    implements Question<DynamicOptionQuestionSnapshot> {
  DynamicOptionQuestion({
    required int id,
    required String title,
    required String optionPrefix,
    required IList<QuestionOption> options,
  }) : _id = id,
       _title = title,
       _optionPrefix = optionPrefix,
       _options = options;

  final int _id;
  final String _title;
  String _optionPrefix;
  IList<QuestionOption> _options;

  @override
  int get id => _id;

  @override
  String get title => _title;

  IList<QuestionOption> get options => _options;

  @override
  DynamicOptionQuestionSnapshot get snapshot {
    return DynamicOptionQuestionSnapshot(
      id: _id,
      title: _title,
      optionPrefix: _optionPrefix,
      options: _options,
    );
  }

  void changeOptionPrefix({
    required String optionPrefix,
  }) {
    _optionPrefix = optionPrefix;

    emitUpdate();
  }

  void selectOption({
    required int optionId,
  }) {
    _options = _options.map((it) {
      return it.copyWith(
        selected: () => it.id == optionId,
      );
    }).toIList();

    emitUpdate();
  }

  void changeOptions({
    required IList<QuestionOption> options,
  }) {
    _options = options;

    emitUpdate();
  }
}

class DynamicOptionQuestionSnapshot with EquatableMixin implements QuestionSnapshot {
  const DynamicOptionQuestionSnapshot({
    required this.id,
    required this.title,
    required this.optionPrefix,
    required this.options,
  });

  @override
  final int id;

  @override
  final String title;

  final String optionPrefix;
  final IList<QuestionOption> options;

  @override
  List<Object?> get props {
    return [
      id,
      title,
      optionPrefix,
      options,
    ];
  }
}
