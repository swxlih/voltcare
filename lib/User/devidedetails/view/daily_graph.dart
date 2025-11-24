

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DailyDeviceGraphPage extends StatelessWidget {
  const DailyDeviceGraphPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daily usage values for each device
    final List<String> deviceNames = ["Bulb", "Fan", "AC", "TV"];
    final List<double> usageValues = [1.2, 0.8, 4.5, 0.6];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Daily Device Usage",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              "Energy Consumption by Device",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),

             SizedBox(height: 20.h),

            // ------------------ BAR CHART ------------------
            SizedBox(
              height: 280.h,
              child: BarChart(
                BarChartData(
                  maxY: 6, // Adjust based on highest usage
                  minY: 0,
                  gridData: FlGridData(show: true),

                  borderData: FlBorderData(show: false),

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 40.sp,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            "${value.toInt()} kWh",
                            style:  TextStyle(fontSize: 10.sp),
                          );
                        },
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          int index = value.toInt();
                          if (index >= 0 && index < deviceNames.length) {
                            return Text(
                              deviceNames[index],
                              style:  TextStyle(fontSize: 12.sp),
                            );
                          }
                          return const Text("");
                        },
                      ),
                    ),
                  ),

                  barGroups: List.generate(
                    deviceNames.length,
                        (index) => BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: usageValues[index],
                          width: 22.w,
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(6.r),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),

             SizedBox(height: 30.h),

            // ------------------ SUMMARY BOX ------------------
            Container(
              padding:  EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Total Usage Today:",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                   SizedBox(height: 6.h),

                  Text(
                    "${usageValues.reduce((a, b) => a + b)} kWh",
                    style:  TextStyle(
                        fontSize: 18.sp,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
