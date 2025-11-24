import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voltcare/User/Homepage/view/add_device.dart';
import 'package:voltcare/User/devidedetails/view/devicedetails.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Dummy device data (replace with Firestore later)
  List<Map<String, dynamic>> devices = [
  {"name": "Bulb", "category": "Bulb", "isOn": false, "icon": Icons.lightbulb},
  {"name": "Fan", "category": "Fan", "isOn": true, "icon": Icons.threesixty_outlined},
  {"name": "AC", "category": "AC", "isOn": false, "icon": Icons.ac_unit},
  {"name": "TV", "category": "TV", "isOn": false, "icon": Icons.tv},
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        leading: SizedBox(),
        title: const Text(
          "VoltCare",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // DAILY SUMMARY CARD
            _dailyUsageCard(),

             SizedBox(height: 20.h),

            // DEVICE TITLE
             Text(
              "Your Devices",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

             SizedBox(height: 12.h),

            // GRID OF DEVICES
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: devices.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                return _deviceCard(index);
              },
            ),

             SizedBox(height: 20.h),
          ],
        ),
      ),

      // Floating Add Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddDevicePage(),));
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // ---------------- DAILY SUMMARY CARD ----------------
  Widget _dailyUsageCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    child: Padding(
      padding:  EdgeInsets.all(16.w),
      child: Row(
        children: [
          
          // Circular usage indicator
          SizedBox(
            height: 70.h,
            width: 70.w,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: 0.75, // 75% used
                  strokeWidth: 7.w,
                  backgroundColor: Colors.grey.shade300,
                  color: Colors.red,
                ),
                 Center(
                  child: Text(
                    "75%",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

           SizedBox(width: 20.w),

          // USAGE DETAILS
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
              Text(
                "Today's Usage",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6.h),
              Text("2.4 kWh used"),
              Text("₹ 18.00 estimated"),
            ],
          ),
        ],
      ),
    ),
  );
}

  // ---------------- DEVICE CARD ----------------
  Widget _deviceCard(int index) {
    final device = devices[index];

    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DeviceDetailsPage(deviceName: device["name"], category: device["category"]),));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(  
              blurRadius: 6.r,
              offset: const Offset(0, 4),
              color: Colors.black12,
            )
          ],
        ),
        padding:  EdgeInsets.all(16.w),
      
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(device["icon"], size: 40.sp, color: Colors.blue),
      
             SizedBox(height: 10.h),
      
            Text(
              device["name"],
              style:  TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
      
             SizedBox(height: 10.h),
      
            Switch(
              value: device["isOn"],
              onChanged: (value) {
                setState(() {
                  devices[index]["isOn"] = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
