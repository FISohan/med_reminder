import 'package:flutter/material.dart';

class MultiChoiceChipInput extends StatefulWidget {
  const MultiChoiceChipInput({
    super.key,
    required this.options,
    required this.onInputChanged,
    this.initialSelections = const [],
  });

  final List<String> options;
  final void Function(List<String> selectedOptions) onInputChanged;
  final List<String> initialSelections;

  @override
  State<MultiChoiceChipInput> createState() => _MultiChoiceChipInputState();
}

class _MultiChoiceChipInputState extends State<MultiChoiceChipInput> {
  late Set<String> _selectedOptions;

  @override
  void initState() {
    super.initState();
    _selectedOptions = widget.initialSelections.toSet();
  }

  void _handleSelection(String option) {
    setState(() {
      if (_selectedOptions.contains(option)) {
        _selectedOptions.remove(option);
      } else {
        _selectedOptions.add(option);
      }
    });
    widget.onInputChanged(_selectedOptions.toList());
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: widget.options.map((option) {
          final isSelected = _selectedOptions.contains(option);
          return FilterChip(
            label: Text(option),
            selected: isSelected,
            onSelected: (bool selected) {
              _handleSelection(option);
            },
            selectedColor: Theme.of(context).colorScheme.primaryContainer,
            checkmarkColor: Theme.of(context).colorScheme.onPrimaryContainer,
          );
        }).toList(),
      ),
    );
  }
}
