import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:testtask/features/presentation/views/home/component/bottom_sheet_calander.dart';

class CustomCalendar extends StatefulWidget {
  const CustomCalendar({super.key});

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    // Normalize selectedDate to date-only (midnight) for consistent comparison
    selectedDate = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
  }

  // Helper to check if two dates are the same day (ignoring time)
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    // Calculate the start date for the current week (Monday of the week containing today)
    final today = DateTime.now();
    final daysToMonday =
        today.weekday -
        1; // 0 if Monday, 6 if Sunday (Dart weekday: 1=Mon,7=Sun)
    final startDate = today.subtract(Duration(days: daysToMonday));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
           Text(
              'Today, ${DateFormat('dd MMM yyyy').format(today)}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            
          ),
          const SizedBox(height: 8),
          // Weekday headers (horizontal row)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (index) {
              const weekdays = ['M', 'TU', 'W', 'TH', 'F', 'SA', 'SU'];
              return Expanded(
                child: Text(
                  weekdays[index],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              );
            }),
          ),
          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (dayIndex) {
                // Calculate the actual date for this cell
                final date = startDate.add(Duration(days: dayIndex));
                final isSelected = _isSameDay(selectedDate, date);
                final isToday = _isSameDay(today, date);

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        // Normalize tapped date to date-only
                        selectedDate = DateTime(
                          date.year,
                          date.month,
                          date.day,
                        );
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Date circle
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            border: isSelected || isToday
                                ? Border.all(color: Colors.green, width: 2)
                                : null,
                            shape: BoxShape.circle,
                            color: const Color(0xff18181C),
                          ),
                          child: Center(
                            child: Text(
                              '${date.day}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        // Green dot below selected date
                        if (isSelected) const SizedBox(height: 5),
                        if (isSelected)
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(top: 2),
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
