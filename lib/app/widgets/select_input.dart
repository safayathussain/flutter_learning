import 'package:flutter/material.dart';

class SelectInput extends StatelessWidget {
  final String? hintText;
  final String labelText;
  final String? errorText;
  final String? value;
  final List<Map<String, String>> options;
  final ValueChanged<String?>? onChanged;

  const SelectInput({
    super.key,
    this.hintText,
    this.labelText = "",
    this.errorText,
    this.value,
    required this.options,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        labelText,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      DropdownButtonFormField<String>(
        value: value,
        dropdownColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          // labelText: labelText,
          errorText: errorText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        items: options.map((option) {
          return DropdownMenuItem<String>(
            value: option['value'],
            child: Text(option['label'] ?? ''),
          );
        }).toList(),
        onChanged: onChanged,
      )
    ]);
  }
}
