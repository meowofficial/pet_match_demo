import 'package:equatable/equatable.dart';

class QuestionOption with EquatableMixin {
  const QuestionOption({
    required this.id,
    required this.title,
    required this.selected,
  });

  final int id;
  final String title;
  final bool selected;

  @override
  List<Object?> get props {
    return [
      id,
      title,
      selected,
    ];
  }

  QuestionOption copyWith({
    int Function()? id,
    String Function()? title,
    bool Function()? selected,
  }) {
    return QuestionOption(
      id: id == null ? this.id : id(),
      title: title == null ? this.title : title(),
      selected: selected == null ? this.selected : selected(),
    );
  }
}
