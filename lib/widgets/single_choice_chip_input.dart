import 'package:flutter/material.dart';

class SingleChoiceChipInput extends StatefulWidget {
  const SingleChoiceChipInput({
    super.key,
    required this.options,
    required this.onInputChanged,
    this.initialSelection,
  });

  final List<String> options;
  final void Function(String selectedOption) onInputChanged;
  final String? initialSelection;

  @override
  State<SingleChoiceChipInput> createState() => _SingleChoiceChipInputState();
}

class _SingleChoiceChipInputState extends State<SingleChoiceChipInput> {
  late String? _selectedOption;

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.initialSelection;
  }

  void _handleSelection(String option) {
    setState(() {
      _selectedOption = option;
    });
    widget.onInputChanged(option);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: widget.options.map((option) {
          final isSelected = _selectedOption == option;
          return ChoiceChip(
            label: Text(option),
            selected: isSelected,
            onSelected: (bool selected) {
              if (selected) {
                _handleSelection(option);
              }
            },
            selectedColor: Theme.of(context).colorScheme.primaryContainer,
          );
        }).toList(),
      ),
    );
  }
}
