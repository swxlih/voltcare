import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 25.w, vertical: 50.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                "Create Account ✨",
                style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold),
              ),

               SizedBox(height: 10.h),

              Text(
                "Fill in your details to sign up",
                style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
              ),

               SizedBox(height: 40.h),

              // Name
              _buildInputField(hint: "Full Name", icon: Icons.person_outline),
               SizedBox(height: 20.h),

              // Email
              _buildInputField(
                hint: "Email",
                icon: Icons.email_outlined,
                keyboard: TextInputType.emailAddress,
              ),
               SizedBox(height: 20.h),

              // Address
              _buildInputField(hint: "Address", icon: Icons.home_outlined),
               SizedBox(height: 20.h),

              // Phone Number
              _buildInputField(
                hint: "Phone Number",
                icon: Icons.phone_outlined,
                keyboard: TextInputType.phone,
              ),
               SizedBox(height: 20.h),

              // Password
              _buildInputField(
                hint: "Password",
                icon: Icons.lock_outline,
                obscureText: true,
              ),

               SizedBox(height: 30.h),

              // Signup Button
              SizedBox(
                width: double.infinity,
                height: 55.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Signup Logic
                  },
                  child:  Text(
                    "Sign Up",
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                ),
              ),

               SizedBox(height: 25.h),

              // Already have an account? Login
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable Input Field widget
  Widget _buildInputField({
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: TextField(
        obscureText: obscureText,
        keyboardType: keyboard,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          prefixIcon: Icon(icon),
          contentPadding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 18.h),
        ),
      ),
    );
  }
}
