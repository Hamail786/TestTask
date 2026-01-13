import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testtask/features/presentation/views/home/component/bottom_sheet_calander.dart';
import 'package:testtask/features/presentation/views/home/component/custom_calander.dart';
import 'package:testtask/features/presentation/views/home/component/my_insight.dart';
import 'package:testtask/features/presentation/views/home/component/work_out_tile.dart';
import 'package:testtask/gen/assets.gen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(Assets.icons.alert, fit: BoxFit.scaleDown),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        Assets.icons.week,
                        fit: BoxFit.scaleDown,
                      ),
                      SizedBox(width: 5),
                      GestureDetector(
                        onTap: () {
                          showCalendar(context);
                        },
                        child: Text(
                          'Week 1/4',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.arrow_drop_down, color: Colors.white),
                    ],
                  ),
                  SvgPicture.asset(
                    Assets.icons.alert,
                    fit: BoxFit.scaleDown,
                    color: Colors.transparent,
                  ),
                ],
              ),
            ),
            CustomCalendar(),
            SizedBox(height: 5),
            Container(
              height: 5,
              width: 32,
              decoration: BoxDecoration(color: Color(0xff282A39)),
            ),
            WorkOutTile(),
      Expanded(child: InsightsWidget())
          ],
        ),
      ),
    );
  }
}
