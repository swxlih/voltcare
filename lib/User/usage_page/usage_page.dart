import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voltcare/User/devidedetails/view/daily_graph.dart';
import 'package:voltcare/User/devidedetails/view/weekly_graph.dart';

class UsagePage extends StatelessWidget {
  const UsagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Usage Overview",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- SUMMARY CARDS ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _summaryCard("Today", "2.4 kWh"),
                _summaryCard("Week", "14.2 kWh"),
                _summaryCard("Month", "52.8 kWh"),
              ],
            ),

             SizedBox(height: 25.h),

             Text(
              "Device Usage",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),

             SizedBox(height: 12.h),

            // ---------------- DEVICE LIST ----------------
            _deviceTile("Bulb", "1.2 kWh today", Icons.lightbulb, context),
            _deviceTile("Fan", "0.8 kWh today", Icons.toys, context),
            _deviceTile("AC", "4.5 kWh today", Icons.ac_unit, context),
            _deviceTile("TV", "0.6 kWh today", Icons.tv, context),

             SizedBox(height: 25.h),

             Text(
              "Analytics",
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),

             SizedBox(height: 12.h),

            // ---------------- ANALYTICS BUTTONS ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _analyticsButton(
                  "Daily Graph",
                  Icons.show_chart,
                  () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DailyDeviceGraphPage(),));
                  },
                ),
                _analyticsButton(
                  "Weekly Graph",
                  Icons.area_chart,
                  () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => WeeklyDeviceGraphPage(),));
                  
                  },
                ),
               
              ],
            )
          ],
        ),
      ),
    );
  }

  // ---------------- SUMMARY CARD ----------------
  Widget _summaryCard(String title, String value) {
    return Container(
      width: 100.w,
      padding:  EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
           SizedBox(height: 8.h),
          Text(
            value,
            style:  TextStyle(
              fontSize: 16.sp,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- DEVICE TILE ----------------
  Widget _deviceTile(
      String name, String usage, IconData icon, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
      child: ListTile(
        leading: Icon(icon, size: 32.sp, color: Colors.blue),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(usage),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade700),
        onTap: () {
          // To device usage detail
        },
      ),
    );
  }

  // ---------------- ANALYTICS BUTTON ----------------
  Widget _analyticsButton(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding:  EdgeInsets.symmetric(vertical: 14.h, horizontal: 18.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              blurRadius: 6.r,
              color: Colors.black12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 30.sp, color: Colors.blue),
             SizedBox(height: 8.h),
            Text(title),
          ],
        ),
      ),
    );
  }
}
