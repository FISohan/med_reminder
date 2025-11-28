import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:med_reminder/data/med.dart';
import 'package:med_reminder/utils/enum_extensions.dart';
import 'package:med_reminder/widgets/input.dart';
import 'package:med_reminder/widgets/input_sections.dart';
import 'package:med_reminder/widgets/multi_choice_chip_input.dart';
import 'package:med_reminder/widgets/photo_input.dart';
import 'package:med_reminder/widgets/single_choice_chip_input.dart';

class AddMed extends StatefulWidget {
  const AddMed({super.key});

  @override
  State<AddMed> createState() => _AddMedState();
}

class _AddMedState extends State<AddMed> {
  final TextEditingController _medicineNameController = TextEditingController();
  final TextEditingController _dosagesController = TextEditingController();
  final TextEditingController _medicineOtherNamesController =
      TextEditingController();
  final TextEditingController _newUsernameController = TextEditingController();

  final _photoInputKey = GlobalKey<PhotoInputState>();
  List<String> _imagePaths = [];
  final List<String> _times = [];

  late Box _usernamesBox;
  List<String> _usernames = [];
  String? _selectedUsername;
  String? _stomachStatus = StomachStatusForDosage.anytime.toShortString();

  @override
  void initState() {
    super.initState();
    _usernamesBox = Hive.box<List<String>>('usernames');
    _loadUsernames();
  }

  void _loadUsernames() {
    final storedUsernames = _usernamesBox.get(
      'user_list',
      defaultValue: <String>[],
    );
    setState(() {
      _usernames = List<String>.from(storedUsernames);
      if (_usernames.isNotEmpty && _selectedUsername == null) {
        _selectedUsername = _usernames.first;
      }
    });
  }

  void _addNewUser() {
    final newUsername = _newUsernameController.text.trim();
    if (newUsername.isNotEmpty && !_usernames.contains(newUsername)) {
      setState(() {
        _usernames.add(newUsername);
        _selectedUsername = newUsername;
      });
      _usernamesBox.put('user_list', _usernames);
      _newUsernameController.clear();
    }
  }

  Future<void> _showAddNewUserDialog() async {
    _newUsernameController.clear();
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add New User'),
          content: TextField(
            controller: _newUsernameController,
            decoration: const InputDecoration(hintText: "New Username"),
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Add'),
              onPressed: () {
                _addNewUser();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _saveMedicine() {
    final medicineName = _medicineNameController.text.trim();
    final dosages = _dosagesController.text.trim();

    if (medicineName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a medicine name.')),
      );
      return;
    }

    if (dosages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the dosage.')),
      );
      return;
    }

    if (_selectedUsername == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a user.')),
      );
      return;
    }

    if (_times.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one time.')),
      );
      return;
    }

    // Stomach status is now optional with a default value.

    final medicine = Medicine(
      name: medicineName,
      dosage: dosages,
      userName: _selectedUsername!,
      otherNames: _medicineOtherNamesController.text.trim(),
      photoPaths: _imagePaths,
      times: _times.map((e) => e.toTime()).toList(),
      stomachStatusForDosage: _stomachStatus!.toStomachStatusForDosage(),
    );

    final medicinesBox = Hive.box<Medicine>('meds');
    medicinesBox.add(medicine);

    _medicineNameController.clear();
    _dosagesController.clear();
    _medicineOtherNamesController.clear();
    _photoInputKey.currentState?.clear();
    setState(() {
      _times.clear();
      _stomachStatus = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Medicine saved successfully!')),
    );
  }

  @override
  void dispose() {
    _medicineNameController.dispose();
    _dosagesController.dispose();
    _medicineOtherNamesController.dispose();
    _newUsernameController.dispose();
    // Boxes are managed at the app level, no need to close them here.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            InputSection(
              sectionTitle: "For Whom",
              children: [
                if (_usernames.isNotEmpty)
                  SingleChoiceChipInput(
                    options: _usernames,
                    onInputChanged: (String value) {
                      setState(() {
                        _selectedUsername = value;
                      });
                    },
                    initialSelection: _selectedUsername,
                  ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text("Add New User"),
                    onPressed: _showAddNewUserDialog,
                  ),
                ),
              ],
            ),
            InputSection(
              sectionTitle: "Add Medicine Details",
              children: [
                TextInput(
                  controller: _medicineNameController,
                  title: "Medicine Name",
                ),
                TextInput(controller: _dosagesController, title: "Dosages"),
                TextInput(
                  controller: _medicineOtherNamesController,
                  title: "Other Names",
                ),
              ],
            ),
            InputSection(
              sectionTitle: "Add Photos of Medicine",
              children: [
                PhotoInput(
                  key: _photoInputKey,
                  onImagesChanged: (List<String> paths) {
                    setState(() {
                      _imagePaths = paths;
                    });
                  },
                ),
              ],
            ),
            InputSection(
              sectionTitle: "At What Time",
              children: [
                MultiChoiceChipInput(
                  options: [
                    Time.morning.toShortString(),
                    Time.noon.toShortString(),
                    Time.night.toShortString(),
                  ],
                  onInputChanged: (List<String> values) {
                    _times.clear();
                    _times.addAll(values);
                  },
                ),
              ],
            ),
            InputSection(
              sectionTitle: "At Which Stomach",
              children: [
                SingleChoiceChipInput(
                  options: [
                    StomachStatusForDosage.anytime.toShortString(),
                    StomachStatusForDosage.empty.toShortString(),
                    StomachStatusForDosage.full.toShortString(),
                  ],
                  onInputChanged: (String value) {
                    _stomachStatus = value;
                  },
                  initialSelection: _stomachStatus,
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.tonal(
              onPressed: _saveMedicine,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
