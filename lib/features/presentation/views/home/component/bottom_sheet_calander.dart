 import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void showCalendar(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CalendarSheet(),
    );
  }
class CalendarSheet extends StatefulWidget {
  const CalendarSheet({super.key});

  @override
  State<CalendarSheet> createState() => _CalendarSheetState();
}

class _CalendarSheetState extends State<CalendarSheet> {
  DateTime focusedMonth = DateTime(2026, 1); // Jan 2026 as current
  DateTime selectedDate = DateTime(2026, 1, 9); // Selected: 9th as today

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Drag handle (gray bar)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Month header with navigation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
                    onPressed: () => setState(() {
                      focusedMonth = DateTime(focusedMonth.year, focusedMonth.month - 1);
                    }),
                  ),
                  Text(
                    DateFormat('MMM yyyy').format(focusedMonth),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, color: Colors.white, size: 28),
                    onPressed: () => setState(() {
                      focusedMonth = DateTime(focusedMonth.year, focusedMonth.month + 1);
                    }),
                  ),
                ],
              ),
            ),
            // Weekday headers (full uppercase names)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: const [
                  Expanded(child: Text('MON', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('TUE', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('WED', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('THU', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('FRI', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('SAT', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                  Expanded(child: Text('SUN', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Date grid (6 rows x 7 cols = 42 cells, hide prev/next month)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final firstDayOfMonth = DateTime(focusedMonth.year, focusedMonth.month, 1);
                    final firstWeekday = firstDayOfMonth.weekday % 7; // 0=Mon, 6=Sun
                    final daysInMonth = DateTime(focusedMonth.year, focusedMonth.month + 1, 0).day;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        childAspectRatio: 1.0,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                      ),
                      itemCount: 42,
                      itemBuilder: (context, index) {
                        final dayOffset = index - firstWeekday;
                        if (dayOffset < 0 || dayOffset >= daysInMonth) {
                          // Hide previous and next month dates: empty cell
                          return const SizedBox.shrink();
                        }

                        // Current month only
                        final date = DateTime(focusedMonth.year, focusedMonth.month, dayOffset + 1);
                        final isSelected = _isSameDay(selectedDate, date);
                        final isToday = _isSameDay(DateTime.now(), date);

                        return GestureDetector(
                          onTap: () => setState(() => selectedDate = date),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.transparent, // No fill
                              border: (isSelected || isToday)
                                  ? Border.all(color: Colors.green, width: 2)
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                '${date.day}',
                                style: TextStyle(
                                  color: (isSelected || isToday)
                                      ? Colors.green // Green text for selected/today
                                      : Colors.white,
                                  fontSize: (isSelected || isToday) ? 14 : 12,
                                  fontWeight: (isSelected || isToday) ? FontWeight.w600 : FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}