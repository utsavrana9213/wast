import 'package:equatable/equatable.dart';

class DropdownState extends Equatable {
  final String? selectedValue;

  const DropdownState({this.selectedValue});

  @override
  List<Object?> get props => [selectedValue];

  DropdownState copyWith({
    String? selectedValue,
  }) {
    return DropdownState(
      selectedValue: selectedValue ?? this.selectedValue,
    );
  }
}