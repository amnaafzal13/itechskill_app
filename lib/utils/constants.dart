import 'package:flutter/material.dart';

class AppConstants {
  // 🔴 CHANGE THIS BASED ON YOUR DEVICE
  // For Android Emulator: 10.0.2.2
  // For iOS Simulator: localhost
  // For Real Device: Your computer's IP (run ipconfig in CMD)
  
  // ✅ FOR PHYSICAL DEVICE (Huawei) - USE YOUR COMPUTER'S IP
  static const String baseUrl = 'https://itechskill.com/api';  // ← CHANGED THIS
  static const String socketUrl = 'https://itechskill.com';     // ← CHANGED THIS
  
  // Colors
  static const Color primaryPurple = Color(0xFF3D1A6E);
  static const Color primaryOrange = Color(0xFFD4A017);
  static const Color darkPurple = Color(0xFF1A1035);
  static const Color lightBg = Color(0xFFF0F2F8);
  static const Color errorRed = Color(0xFFB71C1C);
  
  // User roles
  static const String roleAdmin = 'Admin';
  static const String roleStudent = 'Student';
  
  // User status
  static const String statusActive = 'Active';
  static const String statusInactive = 'Inactive';
  static const String statusSuspended = 'Suspended';
}