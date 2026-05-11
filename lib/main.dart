// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/guest_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:itechskill_app/screens/dashboard_screen.dart';
// import 'package:itechskill_app/services/auth_service.dart';
// import 'package:itechskill_app/services/socket_service.dart';
// import 'package:itechskill_app/utils/constants.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
  
//   // Check if user is already logged in
//   final isLoggedIn = await AuthService.isLoggedIn();
  
//   runApp(MyApp(isLoggedIn: isLoggedIn));
// }

// class MyApp extends StatelessWidget {
//   final bool isLoggedIn;
  
//   const MyApp({super.key, required this.isLoggedIn});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => SocketService()),
//       ],
//       child: MaterialApp(
//         title: 'ITechSkill LMS',
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           primaryColor: AppConstants.primaryPurple,
//           colorScheme: ColorScheme.fromSwatch().copyWith(
//             primary: AppConstants.primaryPurple,
//             secondary: AppConstants.primaryOrange,
//           ),
//           fontFamily: 'Poppins',
//           useMaterial3: true,
//         ),
//         home:  GuestScreen(),
//         // home: isLoggedIn 
//         //     ? const DashboardScreen(userEmail: '', userName: '') 
//         //     : const LoginScreen(),
//         routes: {
//           '/login': (context) => const LoginScreen(),
//           '/register': (context) => const RegisterScreen(),
//           '/dashboard': (context) => const DashboardScreen(userEmail: '', userName: ''),
//         },
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// //  LOGIN SCREEN
// // ─────────────────────────────────────────────

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleSignIn() async {
//     if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please fill in all fields'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }

//     setState(() => _isLoading = true);

//     try {
//       final result = await AuthService.login(
//         _emailController.text.trim(),
//         _passwordController.text,
//       );

//       if (mounted) {
//         if (result['success'] == true) {
//           final user = result['user'];
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//               builder: (context) => DashboardScreen(
//                 userEmail: user.email,
//                 userName: user.fullName,
//               ),
//             ),
//           );
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(result['error'] ?? 'Login failed'),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('Error: ${e.toString()}'),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFF2D1B4E), Color(0xFF6B3F2A)],
//           ),
//         ),
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 32),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 28,
//                     vertical: 40,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.15),
//                         blurRadius: 30,
//                         offset: const Offset(0, 10),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       // Logo
//                       Container(
//                         width: 90,
//                         height: 90,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                             color: Colors.grey.shade300,
//                             width: 2,
//                           ),
//                         ),
//                         child: ClipOval(
//                           child: Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Image.asset(
//                               'assets/images/itechlogo.png',
//                               width: 74,
//                               height: 74,
//                               fit: BoxFit.contain,
//                               errorBuilder: (context, error, stackTrace) {
//                                 print('ERROR LOADING LOGO: $error');
//                                 return Container(
//                                   color: Colors.red,
//                                   child: const Icon(
//                                     Icons.error,
//                                     color: Colors.white,
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),

//                       const Text(
//                         'Welcome Back',
//                         style: TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A2E),
//                         ),
//                       ),

//                       const SizedBox(height: 8),

//                       Text(
//                         'Sign in to continue to your account',
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: Colors.grey.shade500,
//                         ),
//                       ),

//                       const SizedBox(height: 32),

//                       // Email Field
//                       TextField(
//                         controller: _emailController,
//                         keyboardType: TextInputType.emailAddress,
//                         decoration: InputDecoration(
//                           hintText: 'Email Address',
//                           hintStyle: TextStyle(
//                             color: Colors.grey.shade400,
//                             fontSize: 14,
//                           ),
//                           prefixIcon: Icon(
//                             Icons.person_outline,
//                             color: Colors.grey.shade400,
//                             size: 20,
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide(color: Colors.grey.shade200),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide(color: Colors.grey.shade200),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                               color: Color(0xFF2D1B4E),
//                               width: 1.5,
//                             ),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 14,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 16),

//                       // Password Field
//                       TextField(
//                         controller: _passwordController,
//                         obscureText: _obscurePassword,
//                         decoration: InputDecoration(
//                           hintText: 'Password',
//                           hintStyle: TextStyle(
//                             color: Colors.grey.shade400,
//                             fontSize: 14,
//                           ),
//                           prefixIcon: Icon(
//                             Icons.lock_outline,
//                             color: Colors.grey.shade400,
//                             size: 20,
//                           ),
//                           suffixIcon: GestureDetector(
//                             onTap: () => setState(
//                               () => _obscurePassword = !_obscurePassword,
//                             ),
//                             child: Icon(
//                               _obscurePassword
//                                   ? Icons.visibility_outlined
//                                   : Icons.visibility_off_outlined,
//                               color: Colors.grey.shade400,
//                               size: 20,
//                             ),
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide(color: Colors.grey.shade200),
//                           ),
//                           enabledBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: BorderSide(color: Colors.grey.shade200),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                             borderSide: const BorderSide(
//                               color: Color(0xFF2D1B4E),
//                               width: 1.5,
//                             ),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 16,
//                             vertical: 14,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 28),

//                       // Sign In Button
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: DecoratedBox(
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFF8B4A6B), Color(0xFFB5622A)],
//                             ),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: ElevatedButton(
//                             onPressed: _isLoading ? null : _handleSignIn,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.transparent,
//                               shadowColor: Colors.transparent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: _isLoading
//                                 ? const SizedBox(
//                                     width: 22,
//                                     height: 22,
//                                     child: CircularProgressIndicator(
//                                       color: Colors.white,
//                                       strokeWidth: 2.5,
//                                     ),
//                                   )
//                                 : const Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.login,
//                                         color: Colors.white,
//                                         size: 18,
//                                       ),
//                                       SizedBox(width: 8),
//                                       Text(
//                                         'Sign In',
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w600,
//                                           letterSpacing: 0.5,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 20),

//                       // Register link
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(
//                             "Don't have an account? ",
//                             style: TextStyle(
//                               color: Colors.grey.shade500,
//                               fontSize: 13,
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => const RegisterScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               'Register here',
//                               style: TextStyle(
//                                 color: Color(0xFF2D1B4E),
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 decoration: TextDecoration.underline,
//                                 decorationColor: Color(0xFF2D1B4E),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// //  REGISTER SCREEN
// // ─────────────────────────────────────────────

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();

//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleRegister() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => _isLoading = true);

//       try {
//         final result = await AuthService.register(
//           fullName: _nameController.text.trim(),
//           email: _emailController.text.trim(),
//           phone: _phoneController.text.trim(),
//           password: _passwordController.text,
//         );

//         if (mounted) {
//           if (result['success'] == true) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text('Account created successfully!'),
//                 backgroundColor: Colors.green,
//               ),
//             );
//             Navigator.pop(context);
//           } else {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(result['error'] ?? 'Registration failed'),
//                 backgroundColor: Colors.red,
//               ),
//             );
//           }
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('Error: ${e.toString()}'),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       } finally {
//         if (mounted) setState(() => _isLoading = false);
//       }
//     }
//   }

//   InputDecoration _inputDecoration({
//     required String hint,
//     required IconData prefixIcon,
//     Widget? suffixIcon,
//   }) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
//       prefixIcon: Icon(prefixIcon, color: Colors.grey.shade500, size: 20),
//       suffixIcon: suffixIcon,
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: Colors.grey.shade200),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(color: Colors.grey.shade200),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: Color(0xFF2D1B4E), width: 1.5),
//       ),
//       errorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: Colors.red),
//       ),
//       focusedErrorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: const BorderSide(color: Colors.red, width: 1.5),
//       ),
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFF2D1B4E), Color(0xFF6B3F2A)],
//           ),
//         ),
//         child: SafeArea(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 children: [
//                   // Logo
//                   Container(
//                     width: 90,
//                     height: 90,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.grey.shade300, width: 2),
//                     ),
//                     child: ClipOval(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Image.asset(
//                           'assets/images/itechlogo.png',
//                           width: 74,
//                           height: 74,
//                           fit: BoxFit.contain,
//                           errorBuilder: (context, error, stackTrace) {
//                             print('ERROR LOADING LOGO: $error');
//                             return Container(
//                               color: Colors.red,
//                               child: const Icon(
//                                 Icons.error,
//                                 color: Colors.white,
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   const Text(
//                     'Create Account',
//                     style: TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                       letterSpacing: 0.3,
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // Full Name
//                   TextFormField(
//                     controller: _nameController,
//                     keyboardType: TextInputType.name,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your full name';
//                       }
//                       return null;
//                     },
//                     decoration: _inputDecoration(
//                       hint: 'Full Name',
//                       prefixIcon: Icons.person_outline_rounded,
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // Email
//                   TextFormField(
//                     controller: _emailController,
//                     keyboardType: TextInputType.emailAddress,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your email';
//                       }
//                       if (!RegExp(
//                         r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
//                       ).hasMatch(value)) {
//                         return 'Please enter a valid email';
//                       }
//                       return null;
//                     },
//                     decoration: _inputDecoration(
//                       hint: 'Email Address',
//                       prefixIcon: Icons.email_outlined,
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // Phone
//                   TextFormField(
//                     controller: _phoneController,
//                     keyboardType: TextInputType.phone,
//                     validator: (value) {
//                       if (value == null || value.trim().isEmpty) {
//                         return 'Please enter your phone number';
//                       }
//                       if (value.trim().length < 10) {
//                         return 'Please enter a valid phone number';
//                       }
//                       return null;
//                     },
//                     decoration: _inputDecoration(
//                       hint: 'Phone Number',
//                       prefixIcon: Icons.phone_outlined,
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // Password
//                   TextFormField(
//                     controller: _passwordController,
//                     obscureText: _obscurePassword,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter a password';
//                       }
//                       if (value.length < 6) {
//                         return 'Password must be at least 6 characters';
//                       }
//                       return null;
//                     },
//                     decoration: _inputDecoration(
//                       hint: 'Password',
//                       prefixIcon: Icons.lock_outline_rounded,
//                       suffixIcon: GestureDetector(
//                         onTap: () => setState(
//                           () => _obscurePassword = !_obscurePassword,
//                         ),
//                         child: Icon(
//                           _obscurePassword
//                               ? Icons.visibility_outlined
//                               : Icons.visibility_off_outlined,
//                           color: Colors.grey.shade500,
//                           size: 20,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // Confirm Password
//                   TextFormField(
//                     controller: _confirmPasswordController,
//                     obscureText: _obscureConfirmPassword,
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please confirm your password';
//                       }
//                       if (value != _passwordController.text) {
//                         return 'Passwords do not match';
//                       }
//                       return null;
//                     },
//                     decoration: _inputDecoration(
//                       hint: 'Confirm Password',
//                       prefixIcon: Icons.lock_outline_rounded,
//                       suffixIcon: GestureDetector(
//                         onTap: () => setState(
//                           () => _obscureConfirmPassword =
//                               !_obscureConfirmPassword,
//                         ),
//                         child: Icon(
//                           _obscureConfirmPassword
//                               ? Icons.visibility_outlined
//                               : Icons.visibility_off_outlined,
//                           color: Colors.grey.shade500,
//                           size: 20,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 28),

//                   // Register Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 54,
//                     child: DecoratedBox(
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF8B3A6B), Color(0xFFB5622A)],
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: const Color(0xFF8B3A6B).withOpacity(0.4),
//                             blurRadius: 12,
//                             offset: const Offset(0, 6),
//                           ),
//                         ],
//                       ),
//                       child: ElevatedButton(
//                         onPressed: _isLoading ? null : _handleRegister,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.transparent,
//                           shadowColor: Colors.transparent,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child: _isLoading
//                             ? const SizedBox(
//                                 width: 22,
//                                 height: 22,
//                                 child: CircularProgressIndicator(
//                                   color: Colors.white,
//                                   strokeWidth: 2.5,
//                                 ),
//                               )
//                             : const Text(
//                                 'Register',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 17,
//                                   fontWeight: FontWeight.w600,
//                                   letterSpacing: 0.5,
//                                 ),
//                               ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Login link
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         'Already have an account? ',
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.8),
//                           fontSize: 13,
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () => Navigator.pop(context),
//                         child: const Text(
//                           'Login here',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 13,
//                             fontWeight: FontWeight.w700,
//                             decoration: TextDecoration.underline,
//                             decorationColor: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 16),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/coursevideo_screen.dart';
import 'package:itechskill_app/screens/loginscreen.dart';
import 'package:itechskill_app/screens/onboarding_screen.dart';
import 'package:itechskill_app/screens/signup_screen.dart';
import 'package:provider/provider.dart';
import 'package:itechskill_app/widgets/trending_courses.dart';

import 'package:itechskill_app/screens/guest_screen.dart';
import 'package:itechskill_app/screens/dashboard_screen.dart';
import 'package:itechskill_app/services/auth_service.dart';
import 'package:itechskill_app/services/socket_service.dart';
import 'package:itechskill_app/utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isLoggedIn = await AuthService.isLoggedIn();
  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => SocketService())],
      child: MaterialApp(
        title: 'ITechSkill LMS',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppConstants.primaryPurple,
          colorScheme: ColorScheme.fromSeed(seedColor: AppConstants.primaryPurple),
          fontFamily: 'Poppins',
          useMaterial3: true,
        ),
        home: isLoggedIn ? const MainShell(initialIndex: 0) : const OnboardingScreen(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/guest': (context) =>  GuestScreen(),
          '/home': (context) => const MainShell(initialIndex: 0),
          '/courses': (context) => const MainShell(initialIndex: 1),
          '/diplomas': (context) => const MainShell(initialIndex: 2),
          '/cart': (context) => const MainShell(initialIndex: 3),
          '/profile': (context) => const MainShell(initialIndex: 4),
        },
      ),
    );
  }
}

// ===============================================
// MAIN SHELL
// ===============================================

class MainShell extends StatefulWidget {
  final int initialIndex;
  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  static final List<Widget> _screens = [
    HomeTab(),
    _PlaceholderScreen('Courses'),
    _PlaceholderScreen('Diplomas'),
    CartScreen(cart: globalCart), 
    _PlaceholderScreen('Profile'),
  ];

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _ITechAppBar(onNavTap: _onNavTap, currentIndex: _currentIndex),
      drawer: _ITechDrawer(currentIndex: _currentIndex, onNavTap: _onNavTap),
      body: _screens[_currentIndex],
      bottomNavigationBar: _ITechBottomNav(currentIndex: _currentIndex, onTap: _onNavTap),
    );
  }
}

// ===============================================
// HOME TAB
// ===============================================

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 80, color: Color(0xFF22013A)),
          SizedBox(height: 16),
          Text('Welcome to Home', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ===============================================
// APP BAR
// ===============================================

class _ITechAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ValueChanged<int> onNavTap;
  final int currentIndex;

  const _ITechAppBar({required this.onNavTap, required this.currentIndex});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      leading: Builder(builder: (ctx) => IconButton(icon: const Icon(Icons.menu, color: Color(0xFF13032E)), onPressed: () => Scaffold.of(ctx).openDrawer())),
      title: const Text('iTechSkill', style: TextStyle(fontWeight: FontWeight.bold)),
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xFF13032E)),
          onPressed: () => onNavTap(3),
        ),
      ],
    );
  }
}

// ===============================================
// BOTTOM NAV
// ===============================================

class _ITechBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _ITechBottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFF22013A),
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'Courses'),
        BottomNavigationBarItem(icon: Icon(Icons.workspace_premium), label: 'Diplomas'),
        BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}

// ===============================================
// DRAWER
// ===============================================

class _ITechDrawer extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onNavTap;

  const _ITechDrawer({required this.currentIndex, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text('iTechSkill', style: TextStyle(fontSize: 24))),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => onNavTap(0),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book),
            title: const Text('Courses'),
            onTap: () => onNavTap(1),
          ),
          ListTile(
            leading: const Icon(Icons.workspace_premium),
            title: const Text('Diplomas'),
            onTap: () => onNavTap(2),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Cart'),
            onTap: () => onNavTap(3),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () => onNavTap(4),
          ),
        ],
      ),
    );
  }
}

// ===============================================
// SEARCH BAR WIDGET
// ===============================================

class _SearchBarWidget extends StatelessWidget {
  final ValueChanged<String> onSearch;
  const _SearchBarWidget({required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(hintText: 'Search...'),
      onSubmitted: onSearch,
    );
  }
}

// ===============================================
// PLACEHOLDER
// ===============================================

class _PlaceholderScreen extends StatelessWidget {
  final String name;
  const _PlaceholderScreen(this.name, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('$name Screen\nComing Soon...', textAlign: TextAlign.center),
    );
  }
}