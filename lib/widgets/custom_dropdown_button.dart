import 'package:flutter/material.dart';

// Widget Custom Dropdown Button
class CustomDropDownButtonClass extends StatelessWidget {
  final List<String> values;
  final String value; // ✅ Tambahkan parameter ini
  final double width;
  final Function(String?)? onChanged;

  const CustomDropDownButtonClass({
    required this.values,
    required this.value, // ✅ Tambahkan ke constructor
    required this.width,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12),
       decoration: BoxDecoration(
        color: const Color.fromARGB(255, 238, 238, 238),
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      child: DropdownButton<String>(
        isExpanded: true,
        value: value, // ✅ Gunakan value yang benar-benar sedang dipilih
        underline: const SizedBox(),
        items: values.map((String val) {
          return DropdownMenuItem<String>(
            value: val,
            child: Text(val),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
