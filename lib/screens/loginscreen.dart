// import 'package:flutter/material.dart';
// import 'package:itechskill_app/screens/dashboard_screen.dart';
// import 'package:itechskill_app/screens/signup_screen.dart';
// import 'package:itechskill_app/services/api_service.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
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

//   void _handleSignIn() async {
//     if (!_formKey.currentState!.validate()) return;

//     final String email = _emailController.text.trim();
//     final String password = _passwordController.text;

//     setState(() => _isLoading = true);

//     try {
//       final dynamic response = await ApiService.post('auth/login', {
//         'email': email,
//         'password': password,
//       });

//       debugPrint('🔍 Full login response: $response');

//       // ✅ STEP 1: Clear any old cached data first
//       await ApiService.clearUserData();

//       // ✅ STEP 2: Extract token
//       final String? token =
//           response['token']?.toString() ??
//           response['accessToken']?.toString() ??
//           response['access_token']?.toString() ??
//           response['data']?['token']?.toString();

//       debugPrint('🔍 Token extracted: $token');

//       if (token == null || token.isEmpty) {
//         throw Exception('No token received from server.');
//       }

//       // ✅ STEP 3: Save token
//       await ApiService.saveToken(token);

//       // ✅ STEP 4: Save user data
//       // Your auth route returns: { success, data: { id, name, email, role } }
//       // So userRaw = response['data'] which has 'name' key
//       final dynamic userRaw =
//           response['user'] ?? response['data'] ?? response;
//       if (userRaw is Map<String, dynamic>) {
//         await ApiService.saveUserData(userRaw);
//         debugPrint('✅ User data saved: $userRaw');
//       }

//       // ✅ STEP 5: Verify token saved
//       final String? saved = await ApiService.getToken();
//       debugPrint('🔍 Token in storage: ${saved != null ? "✅ FOUND" : "❌ MISSING"}');

//       if (saved == null) {
//         throw Exception('Token could not be saved. Please try again.');
//       }

//       if (!mounted) return;
//       setState(() => _isLoading = false);

//       // ✅ STEP 6: Extract user name correctly
//       // Your backend auth route returns data.name (NOT fullName)
//       // fullName comes from User model populate in other routes
//       final dynamic dataObj = response['data'] ?? response['user'] ?? response;

//       final String userName = (dataObj is Map)
//           ? (dataObj['name']?.toString() ??          // ✅ auth route returns 'name'
//              dataObj['fullName']?.toString() ??      // fallback for other routes
//              response['name']?.toString() ??
//              response['fullName']?.toString() ??
//              email.split('@')[0])                    // last fallback: use email prefix
//           : email.split('@')[0];

//       debugPrint('✅ Logged in as: $userName');

//       // ✅ STEP 7: Navigate to Dashboard
//       if (!mounted) return;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => DashboardScreen(
//             userEmail: email,
//             userName: userName,
//           ),
//         ),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       setState(() => _isLoading = false);

//       debugPrint('❌ Login error: $e');

//       final String errorMsg = e
//           .toString()
//           .replaceAll('Exception: ', '')
//           .replaceAll('FormatException: ', '');

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             errorMsg.isNotEmpty ? errorMsg : 'Login failed. Please try again.',
//           ),
//           backgroundColor: Colors.red,
//           duration: const Duration(seconds: 4),
//         ),
//       );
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
//         child: SafeArea(
//           child: Center(
//             child: SingleChildScrollView(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
//               child: Form(
//                 key: _formKey,
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 22,
//                     vertical: 28,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.2),
//                         blurRadius: 40,
//                         offset: const Offset(0, 12),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // ── Logo ──
//                       Container(
//                         width: 68,
//                         height: 68,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           border: Border.all(
//                               color: Colors.grey.shade300, width: 2),
//                         ),
//                         child: ClipOval(
//                           child: Image.asset(
//                             'assets/images/itechlogo.png',
//                             width: 68,
//                             height: 68,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 color: const Color(0xFF2D1B4E),
//                                 child: const Icon(Icons.school,
//                                     color: Colors.white, size: 32),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       const Text(
//                         'Welcome Back',
//                         style: TextStyle(
//                           fontSize: 26,
//                           fontWeight: FontWeight.bold,
//                           color: Color(0xFF1A1A2E),
//                           letterSpacing: 0.3,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         'Sign in to continue to your account',
//                         style: TextStyle(
//                             fontSize: 13, color: Colors.grey.shade500),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 24),

//                       // ── Email Field ──
//                       TextFormField(
//                         controller: _emailController,
//                         keyboardType: TextInputType.emailAddress,
//                         validator: (value) {
//                           if (value == null || value.isEmpty)
//                             return 'Please enter your email';
//                           if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$')
//                               .hasMatch(value))
//                             return 'Please enter a valid email';
//                           return null;
//                         },
//                         decoration: InputDecoration(
//                           hintText: 'Email Address',
//                           hintStyle: TextStyle(
//                               color: Colors.grey.shade400, fontSize: 13),
//                           prefixIcon: Icon(Icons.person_outline_rounded,
//                               color: Colors.grey.shade400, size: 18),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                           isDense: true,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   BorderSide(color: Colors.grey.shade200)),
//                           enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   BorderSide(color: Colors.grey.shade200)),
//                           focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFF2D1B4E), width: 1.5)),
//                           errorBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.red)),
//                           focusedErrorBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide: const BorderSide(
//                                   color: Colors.red, width: 1.5)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 14, vertical: 10),
//                         ),
//                       ),
//                       const SizedBox(height: 12),

//                       // ── Password Field ──
//                       TextFormField(
//                         controller: _passwordController,
//                         obscureText: _obscurePassword,
//                         validator: (value) {
//                           if (value == null || value.isEmpty)
//                             return 'Please enter your password';
//                           if (value.length < 6)
//                             return 'Password must be at least 6 characters';
//                           return null;
//                         },
//                         decoration: InputDecoration(
//                           hintText: 'Password',
//                           hintStyle: TextStyle(
//                               color: Colors.grey.shade400, fontSize: 13),
//                           prefixIcon: Icon(Icons.lock_outline_rounded,
//                               color: Colors.grey.shade400, size: 18),
//                           suffixIcon: GestureDetector(
//                             onTap: () => setState(
//                                 () => _obscurePassword = !_obscurePassword),
//                             child: Icon(
//                               _obscurePassword
//                                   ? Icons.visibility_outlined
//                                   : Icons.visibility_off_outlined,
//                               color: Colors.grey.shade400,
//                               size: 18,
//                             ),
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                           isDense: true,
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   BorderSide(color: Colors.grey.shade200)),
//                           enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   BorderSide(color: Colors.grey.shade200)),
//                           focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide: const BorderSide(
//                                   color: Color(0xFF2D1B4E), width: 1.5)),
//                           errorBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide:
//                                   const BorderSide(color: Colors.red)),
//                           focusedErrorBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10),
//                               borderSide: const BorderSide(
//                                   color: Colors.red, width: 1.5)),
//                           contentPadding: const EdgeInsets.symmetric(
//                               horizontal: 14, vertical: 10),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: GestureDetector(
//                           onTap: () {},
//                           child: Text(
//                             'Forgot Password?',
//                             style: TextStyle(
//                                 color: Colors.grey.shade500,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w500),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 22),

//                       // ── Sign In Button ──
//                       SizedBox(
//                         width: double.infinity,
//                         height: 46,
//                         child: DecoratedBox(
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(colors: [
//                               Color(0xFF8B3A6B),
//                               Color(0xFFB5622A)
//                             ]),
//                             borderRadius: BorderRadius.circular(10),
//                             boxShadow: [
//                               BoxShadow(
//                                   color: const Color(0xFF8B3A6B)
//                                       .withOpacity(0.4),
//                                   blurRadius: 12,
//                                   offset: const Offset(0, 6))
//                             ],
//                           ),
//                           child: ElevatedButton(
//                             onPressed: _isLoading ? null : _handleSignIn,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.transparent,
//                               shadowColor: Colors.transparent,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                             ),
//                             child: _isLoading
//                                 ? const SizedBox(
//                                     width: 20,
//                                     height: 20,
//                                     child: CircularProgressIndicator(
//                                         color: Colors.white, strokeWidth: 2.5))
//                                 : const Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.login_rounded,
//                                           color: Colors.white, size: 17),
//                                       SizedBox(width: 8),
//                                       Text(
//                                         'Sign In',
//                                         style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 15,
//                                             fontWeight: FontWeight.w600,
//                                             letterSpacing: 0.5),
//                                       ),
//                                     ],
//                                   ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 18),

//                       // ── Register Link ──
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Flexible(
//                             child: Text(
//                               "Don't have an account? ",
//                               style: TextStyle(
//                                   color: Colors.grey.shade500, fontSize: 13),
//                             ),
//                           ),
//                           GestureDetector(
//                             onTap: () => Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) =>
//                                       const RegisterScreen()),
//                             ),
//                             child: const Text(
//                               'Register here',
//                               style: TextStyle(
//                                 color: Color(0xFF2D1B4E),
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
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
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:itechskill_app/screens/dashboard_screen.dart';
import 'package:itechskill_app/screens/signup_screen.dart';
import 'package:itechskill_app/services/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ── FORGOT PASSWORD DIALOG ──
  void _showForgotPasswordDialog() {
    FocusScope.of(context).unfocus();

    final TextEditingController dEmailCont = TextEditingController(
      text: _emailController.text.trim(),
    );
    final TextEditingController dNewPassCont = TextEditingController();
    final TextEditingController dConfirmPassCont = TextEditingController();

    bool obscureNew = true;
    bool obscureConfirm = true;
    bool isDialogLoading = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Row(
                children: [
                  Icon(Icons.lock_reset, color: Color(0xFF8B3A6B)),
                  SizedBox(width: 8),
                  Text(
                    'Reset Password',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Enter your email and new password.',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: dEmailCont,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'Email Address',
                        hintStyle: TextStyle(
                            color: Colors.grey.shade400, fontSize: 13),
                        prefixIcon: Icon(Icons.email_outlined,
                            color: Colors.grey.shade400, size: 18),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: Color(0xFF2D1B4E), width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: dNewPassCont,
                      obscureText: obscureNew,
                      decoration: InputDecoration(
                        hintText: 'New Password',
                        hintStyle: TextStyle(
                            color: Colors.grey.shade400, fontSize: 13),
                        prefixIcon: Icon(Icons.lock_outline_rounded,
                            color: Colors.grey.shade400, size: 18),
                        suffixIcon: GestureDetector(
                          onTap: () =>
                              setDialogState(() => obscureNew = !obscureNew),
                          child: Icon(
                            obscureNew
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Colors.grey.shade400,
                            size: 18,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: Color(0xFF2D1B4E), width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: dConfirmPassCont,
                      obscureText: obscureConfirm,
                      decoration: InputDecoration(
                        hintText: 'Confirm New Password',
                        hintStyle: TextStyle(
                            color: Colors.grey.shade400, fontSize: 13),
                        prefixIcon: Icon(Icons.lock_outline_rounded,
                            color: Colors.grey.shade400, size: 18),
                        suffixIcon: GestureDetector(
                          onTap: () => setDialogState(
                              () => obscureConfirm = !obscureConfirm),
                          child: Icon(
                            obscureConfirm
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Colors.grey.shade400,
                            size: 18,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: Color(0xFF2D1B4E), width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  onPressed: isDialogLoading
                      ? null
                      : () async {
                          final email = dEmailCont.text.trim();
                          final newPass = dNewPassCont.text;
                          final confirmPass = dConfirmPassCont.text;

                          if (email.isEmpty ||
                              newPass.isEmpty ||
                              confirmPass.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('All fields are required'),
                                  backgroundColor: Colors.red),
                            );
                            return;
                          }

                          if (newPass != confirmPass) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Passwords do not match'),
                                  backgroundColor: Colors.red),
                            );
                            return;
                          }

                          setDialogState(() => isDialogLoading = true);

                          try {
                            await ApiService.resetPassword(email, newPass);

                            if (!context.mounted) return;
                            Navigator.pop(context);

                            _emailController.text = email;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('✅ Password changed! Please login.'),
                                backgroundColor: Colors.green,
                                duration: Duration(seconds: 3),
                              ),
                            );
                          } catch (e) {
                            setDialogState(() => isDialogLoading = false);
                            final msg = e
                                .toString()
                                .replaceAll('Exception: ', '');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(msg.isNotEmpty
                                      ? msg
                                      : 'Failed. Please try again.'),
                                  backgroundColor: Colors.red),
                            );
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B3A6B),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: isDialogLoading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2))
                      : const Text('Change Password',
                          style:
                              TextStyle(color: Colors.white, fontSize: 13)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _handleSignIn() async {
    if (!_formKey.currentState!.validate()) return;

    final String email = _emailController.text.trim();
    final String password = _passwordController.text;

    setState(() => _isLoading = true);

    try {
      // ✅ FIXED: Use ApiService.login() which automatically includes deviceId
      final dynamic response = await ApiService.login(email, password);

      await ApiService.clearUserData();

      final String? token = response['token']?.toString() ??
          response['accessToken']?.toString() ??
          response['access_token']?.toString() ??
          response['data']?['token']?.toString();

      if (token == null || token.isEmpty) throw Exception('No token received');

      await ApiService.saveToken(token);

      final dynamic userRaw =
          response['user'] ?? response['data'] ?? response;
      if (userRaw is Map<String, dynamic>) {
        await ApiService.saveUserData(userRaw);
      }

      if (!mounted) return;
      setState(() => _isLoading = false);

      final dynamic dataObj =
          response['data'] ?? response['user'] ?? response;
      final String userName = (dataObj is Map)
          ? (dataObj['name']?.toString() ??
              dataObj['fullName']?.toString() ??
              email.split('@')[0])
          : email.split('@')[0];

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              DashboardScreen(userEmail: email, userName: userName),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceAll('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2D1B4E), Color(0xFF6B3F2A)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
              child: Form(
                key: _formKey,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22, vertical: 28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 40,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.grey.shade300, width: 2),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/itechlogo.png',
                            width: 68,
                            height: 68,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              color: const Color(0xFF2D1B4E),
                              child: const Icon(Icons.school,
                                  color: Colors.white, size: 32),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sign in to continue to your account',
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade500),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            (value == null || value.isEmpty)
                                ? 'Please enter email'
                                : null,
                        decoration: InputDecoration(
                          hintText: 'Email Address',
                          prefixIcon: Icon(Icons.person_outline_rounded,
                              color: Colors.grey.shade400, size: 18),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                BorderSide(color: Colors.grey.shade200),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        validator: (value) =>
                            (value == null || value.isEmpty)
                                ? 'Please enter password'
                                : null,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          prefixIcon: Icon(Icons.lock_outline_rounded,
                              color: Colors.grey.shade400, size: 18),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Colors.grey.shade400,
                              size: 18,
                            ),
                            onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                BorderSide(color: Colors.grey.shade200),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: _showForgotPasswordDialog,
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 12,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF8B3A6B),
                                  Color(0xFFB5622A)
                                ]),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ElevatedButton(
                            onPressed:
                                _isLoading ? null : _handleSignIn,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2))
                                : const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.login_rounded,
                                          color: Colors.white, size: 17),
                                      SizedBox(width: 8),
                                      Text('Sign In',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account? ",
                              style: TextStyle(
                                  color: Colors.grey.shade500, fontSize: 13)),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const RegisterScreen()),
                            ),
                            child: const Text(
                              'Register here',
                              style: TextStyle(
                                  color: Color(0xFF2D1B4E),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  decoration: TextDecoration.underline),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}