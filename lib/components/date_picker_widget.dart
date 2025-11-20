// Define the function outside of any class
import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';

Future<Map<String, String>> pickDateRange({
  required BuildContext context,
  DateTimeRange? initialRange,
  required DateTime minDate,
  required DateTime maxDate,
  int minDays = 7,
  int maxDays = 31,
  Function(DateTimeRange)? onRangeSelected,
}) async {
  final DateTimeRange? picked = await showDateRangePicker(
    context: context,
    firstDate: minDate,
    lastDate: maxDate,
    initialDateRange: initialRange ??
        DateTimeRange(
          start: maxDate.subtract(Duration(days: minDays)),
          end: maxDate, // End at today
        ),
    builder: (context, child) {
      return Theme(
        data: ThemeData.light().copyWith(
          primaryColor: Colors.blue,
          colorScheme: const ColorScheme.light(primary: Colors.blue),
          buttonTheme: const ButtonThemeData(textTheme: ButtonTextTheme.primary),
        ),
        child: child!,
      );
    },
  );

  if (picked != null) {
    int diffDays = picked.end.difference(picked.start).inDays;
    DateTimeRange adjustedRange;

    // Enforce minimum and maximum range
    if (diffDays < minDays) {
      adjustedRange = DateTimeRange(
        start: picked.start,
        end: picked.start.add(Duration(days: minDays)),
      );
     context.showCustomSnackBar("Range adjusted to minimum $minDays days");
    } else if (diffDays > maxDays) {
      adjustedRange = DateTimeRange(
        start: picked.start,
        end: picked.start.add(Duration(days: maxDays)),
      );
      context.showCustomSnackBar("Range adjusted to minimum $minDays days");
    } else {
      adjustedRange = picked;
    }

    // Call the callback with the adjusted range
    if (onRangeSelected != null) {
      onRangeSelected(adjustedRange);
    }

    // print("date======>${adjustedRange.start.toIso8601String()}");
    // return adjustedRange;
    return {
      "start_date": adjustedRange.start.toIso8601String(),
      "end_date": adjustedRange.end.toIso8601String(),
    };
  }
  return {"start_date": "", "end_date": ""};
}






