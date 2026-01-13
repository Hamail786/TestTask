import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testtask/gen/assets.gen.dart';

class TaskView extends StatefulWidget {
  const TaskView({super.key});

  @override
  State<TaskView> createState() => _TaskViewState();
}

class _TaskViewState extends State<TaskView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Training Calendar',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Save action
            },
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            // Week 1 Header
            _buildWeekHeader(
              'Week 1/8',
              'December 8-14',
              isWeekTile: true,
              Colors.blue,
              '60min',
            ),
            const SizedBox(height: 12),
            // Days for Week 1
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: _buildDayRow(
                'Mon',
                8,
                true,
                'Arms workout',
                'Arm Blaster',
                '25-30m',
                Icons.architecture,
                Colors.green,
                isSelected: true,
              ),
            ),
            _buildDayRow('Tue', 9, false, null, null, null, null, null),
            _buildDayRow('Wed', 10, false, null, null, null, null, null),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: _buildDayRow(
                'Thu',
                11,
                true,
                'Leg workout',
                'Leg Day Blitz',
                '25-30m',
                Icons.directions_run,
                Colors.blue,
                isSelected: true,
              ),
            ),
            _buildDayRow('Fri', 12, false, null, null, null, null, null),
            _buildDayRow('Sat', 13, false, null, null, null, null, null),
            _buildDayRow('Sun', 14, false, null, null, null, null, null),
            const SizedBox(height: 24),
            // Week 2 Header
            _buildWeekHeader(
              'Week 2',
              isWeekTile: true,
              'December 14-22',
              Colors.green,
              '60min',
            ),
            const SizedBox(height: 12),
            // Days for Week 2 (empty as per image)
            _buildDayRow('Mon', 14, false, null, null, null, null, null),
            _buildDayRow('Tue', 15, false, null, null, null, null, null),
            _buildDayRow('Wed', 16, false, null, null, null, null, null),
            _buildDayRow('Thu', 17, false, null, null, null, null, null),
            _buildDayRow('Fri', 18, false, null, null, null, null, null),
            _buildDayRow('Sat', 19, false, null, null, null, null, null),
            _buildDayRow('Sun', 20, false, null, null, null, null, null),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekHeader(
    String weekTitle,

    String dateRange,
    Color color,
    String totalTime, {
    bool isWeekTile = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: color)),
        color: isWeekTile ? Colors.black45 : color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                weekTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                dateRange,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
          Text(
            'Total: $totalTime',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayRow(
    String dayName,

    int dayNum,
    bool hasWorkout,
    String? workoutType,
    String? workoutName,
    String? duration,
    IconData? icon,
    Color? iconColor, {
    bool isSelected = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Day label
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                dayName,
                style: TextStyle(
                  color: isSelected ? Colors.white : Color(0xff5D607C),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '$dayNum',
                style: TextStyle(
                  color: isSelected ? Colors.white : Color(0xff5D607C),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          // Workout card or empty
          if (hasWorkout) ...[
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(color: Colors.white, width: 7),
                  ),
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(Assets.icons.dots, fit: BoxFit.scaleDown),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: iconColor!.withOpacity(0.2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  icon ?? Icons.fitness_center,
                                  color: iconColor ?? Colors.white,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  workoutType ?? '',
                                  style: TextStyle(
                                    color: iconColor ?? Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                workoutName ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              Text(
                                duration ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ] else
            const Spacer(),
        ],
      ),
    );
  }
}
