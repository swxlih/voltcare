import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:voltcare/User/Login/view/login_page.dart';

class GetStartPage extends StatelessWidget {
  const GetStartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage("https://media.istockphoto.com/id/1337404673/photo/blue-lightning-plasma-and-electrical-background.jpg?s=612x612&w=0&k=20&c=cUW6PhRASUBm_qzY_QWPLR1h3IC_xttt1ewTpBt8IJY="), // your image path
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Semi-transparent overlay (optional)
          Container(color: Colors.black.withOpacity(0.3)),

          // Bottom Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding:  EdgeInsets.only(bottom: 40.w),
              child: SizedBox(
                width: 250.w,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage()));
                  },
                  child:  Text(
                    "Get Started",
                    style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
