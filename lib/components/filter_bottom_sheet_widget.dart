import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  FilterBottomSheetState createState() => FilterBottomSheetState();
}

class FilterBottomSheetState extends State<FilterBottomSheet> {
  DateTime? selectedDate;
  String sortBy = 'oldest'; // 'newest' or 'oldest'

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: DimensHelper.dimens_60),
            Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_30),
              decoration: const BoxDecoration(
                color: ColorHelper.primaryColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(DimensHelper.dimens_30)),
              ),
              child: Column(
                children: [
                  const Center(
                    child: Text(
                      'FILTER',
                      style: TextStyle(color: ColorHelper.whiteColor, fontSize: DimensHelper.dimens_18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      decoration: BoxDecoration(
                        color: ColorHelper.whiteColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today, size: 18, color: Colors.grey[700]),
                          const SizedBox(width: 10),
                          Text(
                            selectedDate == null
                                ? 'Select Date'
                                : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                            style: TextStyle(color: Colors.grey[800]),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Sort By', style: TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildSortButton('Newest', 'newest'),
                      const SizedBox(width: 10),
                      _buildSortButton('Oldest', 'oldest'),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: const Color(0xFF003366),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      // Add your action
                      // print('Date: $selectedDate, Sort: $sortBy');
                    },
                    child: const Text('CONTINUE', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),


          ],
        ),
        Positioned(
          right: DimensHelper.dimens_20,
          top: DimensHelper.dimens_30,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(DimensHelper.dimens_8),
              decoration: BoxDecoration(
                color: ColorHelper.secondaryColor,
                borderRadius: BorderRadius.circular(DimensHelper.dimens_10),
              ),
              child: const Icon(Icons.close, size: DimensHelper.dimens_28, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSortButton(String label, String value) {
    final isSelected = sortBy == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => sortBy = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFC107) : Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(label,
              style: const TextStyle(
                color: Color(0xFF003366),
                fontWeight: FontWeight.bold,
              )),
        ),
      ),
    );
  }
}










// showModalBottomSheet(
// context: context,
// isScrollControlled: true,
// backgroundColor: Colors.transparent,
// builder: (_) => FilterBottomSheet(),
// );


