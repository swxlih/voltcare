import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for now — replace with Firestore user data later
    String userName = "John Doe";
    String userEmail = "johndoe@gmail.com";
    String userPhone = "+91 9876543210";
    String userAddress = "Kochi, Kerala";
    String meterID = "MTR-452891";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16.w),
        child: Column(
          children: [
            // ---------------- PROFILE IMAGE ----------------
            Center(
              child: CircleAvatar(
                radius: 55.r,
                backgroundColor: Colors.blue.shade100,
                child:  CircleAvatar(
                  radius: 50.r,
                  backgroundImage: AssetImage("assets/profile.png"), // optional
                ),
              ),
            ),

             SizedBox(height: 16.h),

            Text(
              userName,
              style:  TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

             SizedBox(height: 5.h),
            Text(
              userEmail,
              style: TextStyle(color: Colors.grey.shade600),
            ),

             SizedBox(height: 25.h),

            // ---------------- DETAILS CARD ----------------
            _infoCard("Phone", userPhone, Icons.phone),
            _infoCard("Address", userAddress, Icons.location_on),
            _infoCard("Meter ID", meterID, Icons.electric_meter),

             SizedBox(height: 30.h),

            // ---------------- EDIT PROFILE BUTTON ----------------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to edit profile page
                },
                style: ElevatedButton.styleFrom(
                    padding:  EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    )),
                child:  Text(
                  "Edit Profile",
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
            ),

             SizedBox(height: 15.h),

            // ---------------- LOGOUT BUTTON ----------------
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // Add logout logic
                },
                style: OutlinedButton.styleFrom(
                  padding:  EdgeInsets.symmetric(vertical: 14.h),
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child:  Text(
                  "Logout",
                  style: TextStyle(fontSize: 16.sp, color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- REUSABLE CARD ----------------
  Widget _infoCard(String title, String value, IconData icon) {
    return Card(
      elevation: 3,
      margin:  EdgeInsets.only(bottom: 16.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue, size: 30.sp),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(value),
      ),
    );
  }
}
