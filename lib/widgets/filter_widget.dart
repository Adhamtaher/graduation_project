import 'package:flutter/material.dart';
import 'package:graduation_project/core/color_manager.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  int selectedSpeciality = 0;

  final List<Map<String, dynamic>> specialities = [
    {'id': 0, 'name': 'All'},
    {'id': 1, 'name': 'Cardiology'},
    {'id': 2, 'name': 'Dermatology'},
    {'id': 3, 'name': 'Neurology'},
    {'id': 4, 'name': 'Orthopedics'},
    {'id': 5, 'name': 'Pediatrics'},
    {'id': 6, 'name': 'Gynecology'},
    {'id': 7, 'name': 'Ophthalmology'},
    {'id': 8, 'name': 'Urology'},
    {'id': 9, 'name': 'Gastroenterology'},
    {'id': 10, 'name': 'Psychiatry'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 58,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'Sort by',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: ColorManager.textColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Speciality',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: specialities.map((item) {
              final bool isSelected = selectedSpeciality == item['id'];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedSpeciality = item['id'];
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.primaryColor
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item['name'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected ? Colors.white : Color.fromRGBO(36, 36, 36, 0.5),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.pop(context, selectedSpeciality);
              },
              child: const Text(
                'Done',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
