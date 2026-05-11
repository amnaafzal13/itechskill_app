// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:url_launcher/url_launcher.dart';

// // ==================== MODELS ====================
// class PaymentMethod {
//   final String id;
//   final String label;
//   final Color accentColor;
//   final Color bgLight;
//   final List<PaymentDetail> details;
//   final Widget Function() logoBuilder;

//   PaymentMethod({
//     required this.id,
//     required this.label,
//     required this.accentColor,
//     required this.bgLight,
//     required this.details,
//     required this.logoBuilder,
//   });
// }

// class PaymentDetail {
//   final String label;
//   final String value;
//   PaymentDetail({required this.label, required this.value});
// }

// class CourseItem {
//   final String id;
//   final String title;
//   final String price;
//   final String? thumbnail;
//   final String? instructor;

//   CourseItem({
//     required this.id,
//     required this.title,
//     required this.price,
//     this.thumbnail,
//     this.instructor,
//   });
// }

// // ==================== LOGO WIDGETS ====================
// class JazzCashLogo extends StatelessWidget {
//   const JazzCashLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFFCC0000),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           const Center(
//             child: Text('JAZZ',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 6,
//                     fontWeight: FontWeight.w800)),
//           ),
//           Positioned(
//             bottom: 3,
//             left: 0,
//             right: 0,
//             child: const Center(
//               child: Text('Cash',
//                   style: TextStyle(
//                       color: Color(0xFFFFD700),
//                       fontSize: 8,
//                       fontWeight: FontWeight.w900)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class EasypaisaLogo extends StatelessWidget {
//   const EasypaisaLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFF00A550),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             left: 6,
//             top: 6,
//             child: Container(
//               width: 14,
//               height: 14,
//               decoration: const BoxDecoration(
//                   color: Color(0xFFFFD700), shape: BoxShape.circle),
//               child: const Center(
//                 child: Text('e',
//                     style: TextStyle(
//                         color: Color(0xFF00A550),
//                         fontSize: 9,
//                         fontWeight: FontWeight.w900)),
//               ),
//             ),
//           ),
//           Positioned(
//             right: 5,
//             top: 3,
//             child: const Text('easy',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 5.5,
//                     fontWeight: FontWeight.w800)),
//           ),
//           Positioned(
//             right: 5,
//             bottom: 3,
//             child: const Text('paisa',
//                 style: TextStyle(
//                     color: Color(0xFFFFD700),
//                     fontSize: 6.5,
//                     fontWeight: FontWeight.w900)),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class HBLLogo extends StatelessWidget {
//   const HBLLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFF003087),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           const Center(
//             child: Text('HBL',
//                 style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 9,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: 2)),
//           ),
//           Positioned(
//             bottom: 3,
//             left: 0,
//             right: 0,
//             child: const Center(
//               child: Text('BANK',
//                   style: TextStyle(
//                       color: Color(0xFFC8A84B),
//                       fontSize: 5,
//                       fontWeight: FontWeight.w600,
//                       letterSpacing: 0.5)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ==================== STYLED INPUT FIELD ====================
// class _InputField extends StatelessWidget {
//   final IconData icon;
//   final String placeholder;
//   final TextEditingController controller;
//   final Widget? suffixWidget;
//   final bool obscureText;
//   final TextInputType? keyboardType;

//   const _InputField({
//     Key? key,
//     required this.icon,
//     required this.placeholder,
//     required this.controller,
//     this.suffixWidget,
//     this.obscureText = false,
//     this.keyboardType,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 4,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 14),
//             child: Icon(icon, size: 16, color: const Color(0xFFAA94CC)),
//           ),
//           Expanded(
//             child: TextField(
//               controller: controller,
//               obscureText: obscureText,
//               keyboardType: keyboardType,
//               decoration: InputDecoration(
//                 hintText: placeholder,
//                 hintStyle: const TextStyle(
//                     color: Color(0xFFBDB5CC), fontSize: 14),
//                 border: InputBorder.none,
//                 contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 12, vertical: 13),
//               ),
//               style: const TextStyle(
//                   fontSize: 14, color: Color(0xFF1A1228)),
//             ),
//           ),
//           if (suffixWidget != null)
//             Padding(
//               padding: const EdgeInsets.only(right: 10),
//               child: suffixWidget!,
//             ),
//         ],
//       ),
//     );
//   }
// }

// // ==================== STEP BADGE ====================
// class _StepBadge extends StatelessWidget {
//   final String number;
//   final bool active;
//   final bool done;

//   const _StepBadge({
//     Key? key,
//     required this.number,
//     required this.active,
//     required this.done,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 32,
//       height: 32,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: done
//             ? null
//             : (active
//                 ? const LinearGradient(
//                     colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   )
//                 : null),
//         color: done
//             ? const Color(0xFF059669)
//             : (active ? null : const Color(0xFFEDE9F8)),
//         boxShadow: active || done
//             ? [
//                 BoxShadow(
//                   color: (done
//                           ? const Color(0xFF059669)
//                           : const Color(0xFF7C3AED))
//                       .withOpacity(0.3),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 )
//               ]
//             : null,
//       ),
//       child: Center(
//         child: done
//             ? const Icon(Icons.check, color: Colors.white, size: 16)
//             : Text(
//                 number,
//                 style: TextStyle(
//                   color: active
//                       ? Colors.white
//                       : const Color(0xFFAA94CC),
//                   fontSize: 14,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//       ),
//     );
//   }
// }

// // ==================== GRADIENT BUTTON ====================
// class _GradientButton extends StatelessWidget {
//   final String label;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final List<Color> colors;
//   final IconData? leadingIcon;

//   const _GradientButton({
//     Key? key,
//     required this.label,
//     this.onPressed,
//     this.isLoading = false,
//     this.colors = const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//     this.leadingIcon,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: (onPressed == null || isLoading) ? null : onPressed,
//       child: Container(
//         width: double.infinity,
//         height: 50,
//         decoration: BoxDecoration(
//           gradient: (onPressed == null || isLoading)
//               ? null
//               : LinearGradient(
//                   colors: colors,
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//           color: (onPressed == null || isLoading)
//               ? const Color(0xFFD1C4E9)
//               : null,
//           borderRadius: BorderRadius.circular(10),
//           boxShadow: (onPressed != null && !isLoading)
//               ? [
//                   BoxShadow(
//                     color: colors.first.withOpacity(0.4),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   )
//                 ]
//               : null,
//         ),
//         child: Center(
//           child: isLoading
//               ? const SizedBox(
//                   width: 20,
//                   height: 20,
//                   child: CircularProgressIndicator(
//                       strokeWidth: 2.5, color: Colors.white),
//                 )
//               : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     if (leadingIcon != null) ...[
//                       Icon(leadingIcon,
//                           size: 16, color: Colors.white),
//                       const SizedBox(width: 8),
//                     ],
//                     Text(
//                       label,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 15,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 0.3,
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

// // ==================== MAIN CHECKOUT PAGE ====================
// class CheckoutPage extends StatefulWidget {
//   final List<CourseItem> cartItems;
//   final double cartTotal;
//   final double cartOriginalTotal;
//   final VoidCallback clearCart;

//   const CheckoutPage({
//     Key? key,
//     required this.cartItems,
//     required this.cartTotal,
//     required this.cartOriginalTotal,
//     required this.clearCart,
//   }) : super(key: key);

//   @override
//   State<CheckoutPage> createState() => _CheckoutPageState();
// }

// class _CheckoutPageState extends State<CheckoutPage> {
//   // Controllers
//   final _loginEmailCtrl = TextEditingController();
//   final _loginPassCtrl = TextEditingController();
//   final _regNameCtrl = TextEditingController();
//   final _regEmailCtrl = TextEditingController();
//   final _regPhoneCtrl = TextEditingController();
//   final _regPassCtrl = TextEditingController();
//   final _regConfirmCtrl = TextEditingController();
//   final _txIdCtrl = TextEditingController();

//   // Auth state
//   Map<String, dynamic>? _currentUser;
//   String _authTab = "login";
//   bool _authLoading = false;
//   String _authError = "";
//   bool _showPass = false;
//   bool _showPass2 = false;

//   // Checkout state
//   String? _selectedMethod;
//   File? _screenshot;
//   String? _screenshotPath;
//   bool _agreed = false;
//   bool _submitting = false;
//   bool _success = false;
//   String _error = "";
//   String? _copiedKey;
//   bool _summaryOpen = true;
//   String _proofMode = "upload";

//   final String _whatsappNumber = "923485896082";

//   final List<PaymentMethod> _paymentMethods = [
//     PaymentMethod(
//       id: "JazzCash",
//       label: "JazzCash",
//       accentColor: const Color(0xFFCC0000),
//       bgLight: const Color(0xFFFFF5F5),
//       details: [
//         PaymentDetail(label: "Account Number", value: "03309998880"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill"),
//       ],
//       logoBuilder: () => const JazzCashLogo(),
//     ),
//     PaymentMethod(
//       id: "Easypaisa",
//       label: "Easypaisa",
//       accentColor: const Color(0xFF00A550),
//       bgLight: const Color(0xFFF0FDF4),
//       details: [
//         PaymentDetail(label: "Account Number", value: "03309998880"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill"),
//       ],
//       logoBuilder: () => const EasypaisaLogo(),
//     ),
//     PaymentMethod(
//       id: "BankTransfer",
//       label: "Bank Transfer",
//       accentColor: const Color(0xFF003087),
//       bgLight: const Color(0xFFEFF6FF),
//       details: [
//         PaymentDetail(label: "Bank Name", value: "HBL"),
//         PaymentDetail(label: "Account No", value: "1234-5678-9012"),
//         PaymentDetail(label: "IBAN", value: "PK36HABB0000001123456702"),
//         PaymentDetail(label: "Branch Code", value: "0429"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill Pvt Ltd"),
//       ],
//       logoBuilder: () => const HBLLogo(),
//     ),
//   ];

//   bool get isLoggedIn => _currentUser != null;
//   bool get stepTwoActive => isLoggedIn;
//   bool get stepThreeActive => isLoggedIn && _selectedMethod != null;
//   bool get stepFourActive =>
//       isLoggedIn &&
//       _selectedMethod != null &&
//       (_proofMode == "whatsapp" || _screenshot != null);

//   double get progressPct {
//     if (!isLoggedIn) return 10;
//     if (_selectedMethod == null) return 30;
//     if (_screenshot == null && _proofMode == "upload") return 60;
//     if (!_agreed) return 80;
//     return 100;
//   }

//   int get discountPercent {
//     if (widget.cartOriginalTotal > 0) {
//       return ((1 - widget.cartTotal / widget.cartOriginalTotal) * 100)
//           .round();
//     }
//     return 0;
//   }

//   PaymentMethod? get activeMethod {
//     if (_selectedMethod == null) return null;
//     return _paymentMethods.firstWhere((m) => m.id == _selectedMethod,
//         orElse: () => _paymentMethods[0]);
//   }

//   @override
//   void dispose() {
//     _loginEmailCtrl.dispose();
//     _loginPassCtrl.dispose();
//     _regNameCtrl.dispose();
//     _regEmailCtrl.dispose();
//     _regPhoneCtrl.dispose();
//     _regPassCtrl.dispose();
//     _regConfirmCtrl.dispose();
//     _txIdCtrl.dispose();
//     super.dispose();
//   }

//   // ==================== BUILD ====================
//   @override
//   Widget build(BuildContext context) {
//     if (_success) return _buildSuccessScreen();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3FA),
//       body: Column(
//         children: [
//           _buildHeader(),
//           _buildProgressBar(),
//           Expanded(
//             child: SingleChildScrollView(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   final isWide = constraints.maxWidth > 700;
//                   if (isWide) {
//                     return Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           flex: 3,
//                           child: _buildLeftColumn(),
//                         ),
//                         const SizedBox(width: 20),
//                         SizedBox(
//                           width: 300,
//                           child: _buildOrderSummary(),
//                         ),
//                       ],
//                     );
//                   }
//                   return Column(
//                     children: [
//                       _buildLeftColumn(),
//                       const SizedBox(height: 16),
//                       _buildOrderSummary(),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLeftColumn() {
//     return Column(
//       children: [
//         _buildStep1Account(),
//         const SizedBox(height: 14),
//         _buildStep2PaymentMethod(),
//         const SizedBox(height: 14),
//         if (activeMethod != null) ...[
//           _buildPaymentDetails(),
//           const SizedBox(height: 14),
//         ],
//         _buildStep3SendProof(),
//         const SizedBox(height: 14),
//         _buildStep4Confirm(),
//       ],
//     );
//   }

//   // ── HEADER ──
//   Widget _buildHeader() {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(bottom: BorderSide(color: Color(0xFFEDE9F8))),
//       ),
//       padding:
//           const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//       child: Row(
//         children: [
//           // Brand
//           Row(
//             children: [
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF4A1272), Color(0xFF9333EA)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Center(
//                   child: Text('i',
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w900,
//                           fontSize: 16)),
//                 ),
//               ),
//               const SizedBox(width: 8),
//               const Text(
//                 'ITechSkill',
//                 style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w800,
//                     color: Color(0xFF2D1B4E)),
//               ),
//             ],
//           ),
//           const SizedBox(width: 10),
//           Container(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF3E8FF),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               'Checkout',
//               style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: Color(0xFF7C3AED)),
//             ),
//           ),
//           const Spacer(),
//           if (isLoggedIn)
//             Container(
//               margin: const EdgeInsets.only(right: 10),
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 10, vertical: 5),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFF3E8FF),
//                 borderRadius: BorderRadius.circular(20),
//                 border:
//                     Border.all(color: const Color(0xFFE9D5FF)),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 20,
//                     height: 20,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//                       ),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Center(
//                       child: Text(
//                         (_currentUser?['name'] ?? 'U')[0]
//                             .toUpperCase(),
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w800),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 6),
//                   Text(
//                     _currentUser?['name'] ?? '',
//                     style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF7C3AED)),
//                   ),
//                 ],
//               ),
//             ),
//           OutlinedButton.icon(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(Icons.arrow_back_ios_new,
//                 size: 12, color: Color(0xFF7C3AED)),
//             label: const Text('Back to Cart',
//                 style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF7C3AED))),
//             style: OutlinedButton.styleFrom(
//               side: const BorderSide(color: Color(0xFFDDD6FE)),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8)),
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 12, vertical: 8),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── PROGRESS BAR ──
//   Widget _buildProgressBar() {
//     return Container(
//       height: 4,
//       color: const Color(0xFFEDE9F8),
//       child: FractionallySizedBox(
//         widthFactor: progressPct / 100,
//         alignment: Alignment.centerLeft,
//         child: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ── STEP CARD SHELL ──
//   Widget _buildStepCard({
//     required String number,
//     required bool active,
//     required bool done,
//     required String title,
//     required String subtitle,
//     required Widget body,
//     double opacity = 1.0,
//   }) {
//     return Opacity(
//       opacity: opacity,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: active
//                 ? const Color(0xFFDDD6FE)
//                 : const Color(0xFFF0EBF9),
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.04),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding:
//                   const EdgeInsets.fromLTRB(20, 18, 20, 14),
//               child: Row(
//                 children: [
//                   _StepBadge(
//                       number: number, active: active, done: done),
//                   const SizedBox(width: 14),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(title,
//                             style: const TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228))),
//                         const SizedBox(height: 2),
//                         Text(subtitle,
//                             style: const TextStyle(
//                                 fontSize: 12,
//                                 color: Color(0xFFAA94CC))),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               height: 1,
//               color: const Color(0xFFF5F0FC),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: body,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── STEP 1: ACCOUNT ──
//   Widget _buildStep1Account() {
//     return _buildStepCard(
//       number: "1",
//       active: !isLoggedIn,
//       done: isLoggedIn,
//       title: isLoggedIn
//           ? "Signed in as ${_currentUser?['name'] ?? _currentUser?['email']}"
//           : "Sign In or Create Account",
//       subtitle: isLoggedIn
//           ? "You're all set — proceed to payment below"
//           : "Required to complete your order",
//       body: isLoggedIn ? _buildLoggedInBox() : _buildAuthForms(),
//     );
//   }

//   Widget _buildLoggedInBox() {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0FDF4),
//         border: Border.all(
//             color: const Color(0xFFBBF7D0), width: 1.5),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 42,
//             height: 42,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                   colors: [Color(0xFF6B21A8), Color(0xFF9333EA)]),
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: Text(
//                 (_currentUser?['name'] ?? 'U')[0].toUpperCase(),
//                 style: const TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.w800,
//                     fontSize: 16),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(_currentUser?['name'] ?? '',
//                     style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w700,
//                         color: Color(0xFF166534))),
//                 Text(_currentUser?['email'] ?? '',
//                     style: const TextStyle(
//                         fontSize: 12, color: Color(0xFF15803D))),
//               ],
//             ),
//           ),
//           TextButton(
//             onPressed: _handleLogout,
//             style: TextButton.styleFrom(
//               side:
//                   const BorderSide(color: Color(0xFF86EFAC)),
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(6)),
//             ),
//             child: const Text('Sign out',
//                 style: TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF166534))),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAuthForms() {
//     return Column(
//       children: [
//         // Tab switcher
//         Container(
//           decoration: BoxDecoration(
//             color: const Color(0xFFF5F3FA),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: const Color(0xFFEDE9F8)),
//           ),
//           padding: const EdgeInsets.all(4),
//           child: Row(
//             children: [
//               Expanded(
//                   child: _buildAuthTabBtn("login", "Sign In")),
//               Expanded(
//                   child: _buildAuthTabBtn(
//                       "register", "Create Account")),
//             ],
//           ),
//         ),
//         const SizedBox(height: 18),
//         if (_authTab == "login") _buildLoginForm(),
//         if (_authTab == "register") _buildRegisterForm(),
//       ],
//     );
//   }

//   Widget _buildAuthTabBtn(String tab, String label) {
//     final isActive = _authTab == tab;
//     return GestureDetector(
//       onTap: () => setState(() {
//         _authTab = tab;
//         _authError = "";
//       }),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(vertical: 10),
//         decoration: BoxDecoration(
//           color:
//               isActive ? Colors.white : Colors.transparent,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: isActive
//               ? [
//                   BoxShadow(
//                     color:
//                         Colors.black.withOpacity(0.06),
//                     blurRadius: 6,
//                     offset: const Offset(0, 1),
//                   )
//                 ]
//               : null,
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               color: isActive
//                   ? const Color(0xFF6B21A8)
//                   : const Color(0xFF9CA3AF),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLoginForm() {
//     return Column(
//       children: [
//         _InputField(
//           icon: Icons.email_outlined,
//           placeholder: "Email address",
//           controller: _loginEmailCtrl,
//           keyboardType: TextInputType.emailAddress,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Password",
//           controller: _loginPassCtrl,
//           obscureText: !_showPass,
//           suffixWidget: GestureDetector(
//             onTap: () =>
//                 setState(() => _showPass = !_showPass),
//             child: Icon(
//               _showPass
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         if (_authError.isNotEmpty) ...[
//           const SizedBox(height: 10),
//           _buildErrorBox(_authError),
//         ],
//         const SizedBox(height: 14),
//         _GradientButton(
//           label: "Sign In & Continue →",
//           onPressed: _handleLogin,
//           isLoading: _authLoading,
//           colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//         ),
//       ],
//     );
//   }

//   Widget _buildRegisterForm() {
//     return Column(
//       children: [
//         _InputField(
//           icon: Icons.person_outline,
//           placeholder: "Full name",
//           controller: _regNameCtrl,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.email_outlined,
//           placeholder: "Email address",
//           controller: _regEmailCtrl,
//           keyboardType: TextInputType.emailAddress,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.phone_outlined,
//           placeholder: "Phone number (optional)",
//           controller: _regPhoneCtrl,
//           keyboardType: TextInputType.phone,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Password",
//           controller: _regPassCtrl,
//           obscureText: !_showPass,
//           suffixWidget: GestureDetector(
//             onTap: () =>
//                 setState(() => _showPass = !_showPass),
//             child: Icon(
//               _showPass
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Confirm password",
//           controller: _regConfirmCtrl,
//           obscureText: !_showPass2,
//           suffixWidget: GestureDetector(
//             onTap: () =>
//                 setState(() => _showPass2 = !_showPass2),
//             child: Icon(
//               _showPass2
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         if (_authError.isNotEmpty) ...[
//           const SizedBox(height: 10),
//           _buildErrorBox(_authError),
//         ],
//         const SizedBox(height: 14),
//         _GradientButton(
//           label: "Create Account & Continue →",
//           onPressed: _handleRegister,
//           isLoading: _authLoading,
//           colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//         ),
//       ],
//     );
//   }

//   // ── STEP 2: PAYMENT METHOD ──
//   Widget _buildStep2PaymentMethod() {
//     return _buildStepCard(
//       number: "2",
//       active: stepTwoActive && _selectedMethod == null,
//       done: _selectedMethod != null,
//       title: "Choose Payment Method",
//       subtitle: stepTwoActive
//           ? "Select how you'd like to pay"
//           : "Sign in first to continue",
//       opacity: stepTwoActive ? 1.0 : 0.45,
//       body: Row(
//         children: _paymentMethods.map((method) {
//           final isSelected = _selectedMethod == method.id;
//           return Expanded(
//             child: GestureDetector(
//               onTap: stepTwoActive
//                   ? () => setState(() {
//                         _selectedMethod = method.id;
//                         _error = "";
//                       })
//                   : null,
//               child: AnimatedContainer(
//                 duration:
//                     const Duration(milliseconds: 200),
//                 margin: const EdgeInsets.symmetric(
//                     horizontal: 4),
//                 padding: const EdgeInsets.symmetric(
//                     vertical: 14, horizontal: 8),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: isSelected
//                         ? method.accentColor
//                         : const Color(0xFFE5E7EB),
//                     width: 2,
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                   color: isSelected
//                       ? method.bgLight
//                       : Colors.white,
//                   boxShadow: isSelected
//                       ? [
//                           BoxShadow(
//                             color: method.accentColor
//                                 .withOpacity(0.15),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           )
//                         ]
//                       : null,
//                 ),
//                 child: Column(
//                   children: [
//                     method.logoBuilder(),
//                     const SizedBox(height: 8),
//                     Text(
//                       method.label,
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w700,
//                         color: isSelected
//                             ? method.accentColor
//                             : const Color(0xFF6B7280),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // ── PAYMENT DETAILS ──
//   Widget _buildPaymentDetails() {
//     final method = activeMethod!;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//             color: method.accentColor.withOpacity(0.3),
//             width: 1.5),
//         boxShadow: [
//           BoxShadow(
//             color: method.accentColor.withOpacity(0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding:
//                 const EdgeInsets.fromLTRB(20, 18, 20, 14),
//             child: Row(
//               children: [
//                 _StepBadge(
//                     number: "2", active: false, done: true),
//                 const SizedBox(width: 14),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                     children: [
//                       RichText(
//                         text: TextSpan(children: [
//                           const TextSpan(
//                             text: "Send ",
//                             style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228)),
//                           ),
//                           TextSpan(
//                             text:
//                                 "\$${widget.cartTotal.toStringAsFixed(2)}",
//                             style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w700,
//                                 color: method.accentColor),
//                           ),
//                           TextSpan(
//                             text:
//                                 " via ${method.label}",
//                             style: const TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228)),
//                           ),
//                         ]),
//                       ),
//                       const Text(
//                           "Copy the details and complete your transfer",
//                           style: TextStyle(
//                               fontSize: 12,
//                               color: Color(0xFFAA94CC))),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(height: 1, color: const Color(0xFFF5F0FC)),
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                         color:
//                             method.accentColor.withOpacity(0.2),
//                         width: 1.5),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Column(
//                     children:
//                         method.details.asMap().entries.map((e) {
//                       final i = e.key;
//                       final d = e.value;
//                       final copyKey = "${method.id}-$i";
//                       return Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 11),
//                         decoration: BoxDecoration(
//                           border: i < method.details.length - 1
//                               ? const Border(
//                                   bottom: BorderSide(
//                                       color: Color(0xFFF3F4F6)))
//                               : null,
//                         ),
//                         child: Row(
//                           mainAxisAlignment:
//                               MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(d.label,
//                                 style: const TextStyle(
//                                     fontSize: 12,
//                                     color: Color(0xFF6B7280))),
//                             Row(
//                               children: [
//                                 Text(d.value,
//                                     style: const TextStyle(
//                                         fontSize: 13,
//                                         fontWeight:
//                                             FontWeight.w700,
//                                         color:
//                                             Color(0xFF1A1228))),
//                                 const SizedBox(width: 8),
//                                 GestureDetector(
//                                   onTap: () =>
//                                       _handleCopy(
//                                           d.value, copyKey),
//                                   child: AnimatedContainer(
//                                     duration: const Duration(
//                                         milliseconds: 200),
//                                     padding:
//                                         const EdgeInsets.symmetric(
//                                             horizontal: 9,
//                                             vertical: 4),
//                                     decoration: BoxDecoration(
//                                       color: _copiedKey == copyKey
//                                           ? const Color(0xFFD1FAE5)
//                                           : const Color(0xFFF3F4F6),
//                                       borderRadius:
//                                           BorderRadius.circular(6),
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         Icon(
//                                           _copiedKey == copyKey
//                                               ? Icons.check
//                                               : Icons.copy,
//                                           size: 11,
//                                           color: _copiedKey ==
//                                                   copyKey
//                                               ? const Color(
//                                                   0xFF059669)
//                                               : const Color(
//                                                   0xFF6B7280),
//                                         ),
//                                         const SizedBox(width: 4),
//                                         Text(
//                                           _copiedKey == copyKey
//                                               ? "Copied"
//                                               : "Copy",
//                                           style: TextStyle(
//                                             fontSize: 11,
//                                             fontWeight:
//                                                 FontWeight.w600,
//                                             color: _copiedKey ==
//                                                     copyKey
//                                                 ? const Color(
//                                                     0xFF059669)
//                                                 : const Color(
//                                                     0xFF6B7280),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 10, horizontal: 14),
//                   decoration: BoxDecoration(
//                     color: method.accentColor,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text("💳 ",
//                           style: TextStyle(fontSize: 14)),
//                       const Text("Send exactly: ",
//                           style: TextStyle(
//                               fontSize: 14,
//                               color: Colors.white)),
//                       Text(
//                           "\$${widget.cartTotal.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white)),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFFBEB),
//                     border: Border.all(
//                         color: const Color(0xFFFCD34D)),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Text(
//                     "⚠️ Sending a different amount may delay verification. Include your name or phone in the transfer note.",
//                     style: TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFFB45309)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STEP 3: SEND PROOF ──
//   Widget _buildStep3SendProof() {
//     return _buildStepCard(
//       number: "3",
//       active: stepThreeActive,
//       done: stepFourActive,
//       title: "Send Payment Proof",
//       subtitle: !stepTwoActive
//           ? "Sign in first"
//           : !stepThreeActive
//               ? "Select a payment method first"
//               : "Choose how to send your screenshot",
//       opacity: stepThreeActive ? 1.0 : 0.45,
//       body: Column(
//         children: [
//           // Mode toggle
//           Row(
//             children: [
//               Expanded(
//                 child: _buildProofTab(
//                     "upload",
//                     "Upload Here",
//                     Icons.cloud_upload_outlined),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _buildProofTab("whatsapp",
//                     "Send via WhatsApp", Icons.chat_bubble_outline),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           if (_proofMode == "upload") _buildUploadSection(),
//           if (_proofMode == "whatsapp")
//             _buildWhatsAppSection(),
//         ],
//       ),
//     );
//   }

//   Widget _buildProofTab(
//       String mode, String label, IconData icon) {
//     final isActive = _proofMode == mode;
//     final isWA = mode == "whatsapp";
//     return GestureDetector(
//       onTap: stepThreeActive
//           ? () => setState(() {
//                 _proofMode = mode;
//                 if (mode == "whatsapp") {
//                   _screenshot = null;
//                   _screenshotPath = null;
//                 }
//                 _error = "";
//               })
//           : null,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(vertical: 11),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: isActive
//                 ? (isWA
//                     ? const Color(0xFF25D366)
//                     : const Color(0xFF7C3AED))
//                 : const Color(0xFFE5E7EB),
//             width: 1.5,
//           ),
//           borderRadius: BorderRadius.circular(10),
//           color: isActive
//               ? (isWA
//                   ? const Color(0xFFF0FDF4)
//                   : const Color(0xFFF5F0FF))
//               : Colors.white,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon,
//                 size: 14,
//                 color: isActive
//                     ? (isWA
//                         ? const Color(0xFF16A34A)
//                         : const Color(0xFF7C3AED))
//                     : const Color(0xFF9CA3AF)),
//             const SizedBox(width: 6),
//             Text(label,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w700,
//                   color: isActive
//                       ? (isWA
//                           ? const Color(0xFF16A34A)
//                           : const Color(0xFF7C3AED))
//                       : const Color(0xFF9CA3AF),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildUploadSection() {
//     return Column(
//       children: [
//         GestureDetector(
//           onTap: _pickScreenshot,
//           child: Container(
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: _screenshotPath != null
//                     ? const Color(0xFF059669)
//                     : const Color(0xFFDDD6FE),
//                 width: 2,
//               ),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: _screenshotPath != null
//                 ? Stack(
//                     children: [
//                       ClipRRect(
//                         borderRadius:
//                             BorderRadius.circular(10),
//                         child: Image.file(
//                           File(_screenshotPath!),
//                           height: 200,
//                           width: double.infinity,
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                       Positioned.fill(
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.black
//                                 .withOpacity(0.4),
//                             borderRadius:
//                                 BorderRadius.circular(10),
//                           ),
//                           child: const Center(
//                             child: Column(
//                               mainAxisSize:
//                                   MainAxisSize.min,
//                               children: [
//                                 Icon(
//                                     Icons.cloud_upload,
//                                     color: Colors.white,
//                                     size: 26),
//                                 SizedBox(height: 6),
//                                 Text("Change screenshot",
//                                     style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 13,
//                                         fontWeight:
//                                             FontWeight.w600)),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   )
//                 : Container(
//                     padding: const EdgeInsets.symmetric(
//                         vertical: 32, horizontal: 20),
//                     child: Column(
//                       children: [
//                         Container(
//                           width: 50,
//                           height: 50,
//                           decoration: BoxDecoration(
//                             color:
//                                 const Color(0xFFF5F0FF),
//                             borderRadius:
//                                 BorderRadius.circular(12),
//                           ),
//                           child: const Icon(
//                               Icons.cloud_upload_outlined,
//                               size: 24,
//                               color: Color(0xFF9333EA)),
//                         ),
//                         const SizedBox(height: 10),
//                         const Text(
//                           "Click or drag to upload screenshot",
//                           style: TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xFF4B3F6B)),
//                         ),
//                         const SizedBox(height: 4),
//                         const Text("JPG, PNG — max 5 MB",
//                             style: TextStyle(
//                                 fontSize: 11,
//                                 color: Color(0xFFAA94CC))),
//                       ],
//                     ),
//                   ),
//           ),
//         ),
//         const SizedBox(height: 12),
//         _InputField(
//           icon: Icons.tag,
//           placeholder: "Transaction ID (optional but recommended)",
//           controller: _txIdCtrl,
//         ),
//       ],
//     );
//   }

//   Widget _buildWhatsAppSection() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0FDF4),
//         border: Border.all(
//             color: const Color(0xFFBBF7D0), width: 1.5),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 60,
//             height: 60,
//             decoration: const BoxDecoration(
//               color: Color(0xFFDCFCE7),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(Icons.chat_bubble_outline,
//                 size: 30, color: Color(0xFF25D366)),
//           ),
//           const SizedBox(height: 10),
//           const Text("We'll open WhatsApp for you",
//               style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w800,
//                   color: Color(0xFF166534))),
//           const SizedBox(height: 8),
//           const Text(
//             "After confirming below, WhatsApp will open with your order details pre-filled. Just attach your payment screenshot and hit send.",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//                 fontSize: 12, color: Color(0xFF15803D)),
//           ),
//           const SizedBox(height: 12),
//           Container(
//             padding: const EdgeInsets.symmetric(
//                 horizontal: 16, vertical: 6),
//             decoration: BoxDecoration(
//               color: const Color(0xFFBBF7D0),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text("📱 03309998880",
//                 style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF14532D))),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STEP 4: CONFIRM ──
//   Widget _buildStep4Confirm() {
//     return _buildStepCard(
//       number: "4",
//       active: stepFourActive,
//       done: false,
//       title: "Confirm & Submit",
//       subtitle: "Review and place your order",
//       opacity: stepFourActive ? 1.0 : 0.45,
//       body: Column(
//         children: [
//           // Agreement row
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(
//               color: _agreed
//                   ? const Color(0xFFF5F0FF)
//                   : const Color(0xFFFAFAFA),
//               border: Border.all(
//                 color: _agreed
//                     ? const Color(0xFFDDD6FE)
//                     : const Color(0xFFE5E7EB),
//               ),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: 22,
//                   height: 22,
//                   child: Checkbox(
//                     value: _agreed,
//                     onChanged: stepFourActive
//                         ? (v) => setState(() {
//                               _agreed = v ?? false;
//                               _error = "";
//                             })
//                         : null,
//                     activeColor: const Color(0xFF7C3AED),
//                     shape: RoundedRectangleBorder(
//                         borderRadius:
//                             BorderRadius.circular(4)),
//                     materialTapTargetSize:
//                         MaterialTapTargetSize.shrinkWrap,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     _proofMode == "upload"
//                         ? "I confirm I have sent the exact payment amount and the screenshot above is accurate. I agree to the Terms of Use."
//                         : "I confirm I have sent the exact payment amount and I will send my screenshot on WhatsApp. I agree to the Terms of Use.",
//                     style: const TextStyle(
//                         fontSize: 13,
//                         color: Color(0xFF4B3F6B),
//                         height: 1.4),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           if (_error.isNotEmpty) ...[
//             const SizedBox(height: 10),
//             _buildErrorBox(_error),
//           ],
//           const SizedBox(height: 14),
//           _GradientButton(
//             label: _proofMode == "whatsapp"
//                 ? "Send via WhatsApp"
//                 : "Submit Order →",
//             onPressed: (!_agreed || _submitting)
//                 ? null
//                 : _handleSubmit,
//             isLoading: _submitting,
//             colors: _proofMode == "whatsapp"
//                 ? const [Color(0xFF16A34A), Color(0xFF22C55E)]
//                 : const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//             leadingIcon: _proofMode == "whatsapp"
//                 ? Icons.chat_bubble_outline
//                 : null,
//           ),
//           const SizedBox(height: 14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: const [
//               Icon(Icons.shield_outlined,
//                   size: 13, color: Color(0xFFAA94CC)),
//               SizedBox(width: 5),
//               Text("Admin-verified enrollment",
//                   style: TextStyle(
//                       fontSize: 11,
//                       color: Color(0xFFAA94CC))),
//               SizedBox(width: 16),
//               Icon(Icons.access_time,
//                   size: 13, color: Color(0xFFAA94CC)),
//               SizedBox(width: 5),
//               Text("Access within a few hours",
//                   style: TextStyle(
//                       fontSize: 11,
//                       color: Color(0xFFAA94CC))),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ── ORDER SUMMARY ──
//   Widget _buildOrderSummary() {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         border:
//             Border.all(color: const Color(0xFFF0EBF9)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           GestureDetector(
//             onTap: () =>
//                 setState(() => _summaryOpen = !_summaryOpen),
//             child: Padding(
//               padding: const EdgeInsets.all(18),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 32,
//                     height: 32,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF3E8FF),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Icon(
//                         Icons.shopping_bag_outlined,
//                         size: 16,
//                         color: Color(0xFF7C3AED)),
//                   ),
//                   const SizedBox(width: 10),
//                   const Text("Order Summary",
//                       style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF1A1228))),
//                   const SizedBox(width: 8),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 8, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF3E8FF),
//                       borderRadius:
//                           BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       "${widget.cartItems.length} ${widget.cartItems.length == 1 ? "course" : "courses"}",
//                       style: const TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xFF7C3AED)),
//                     ),
//                   ),
//                   const Spacer(),
//                   Icon(
//                     _summaryOpen
//                         ? Icons.expand_less
//                         : Icons.expand_more,
//                     size: 18,
//                     color: const Color(0xFFAA94CC),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (_summaryOpen) ...[
//             Container(
//                 height: 1,
//                 color: const Color(0xFFF5F0FC)),
//             Padding(
//               padding:
//                   const EdgeInsets.fromLTRB(16, 14, 16, 0),
//               child: Column(
//                 children: widget.cartItems.map((item) {
//                   return Padding(
//                     padding:
//                         const EdgeInsets.only(bottom: 12),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 50,
//                           height: 38,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                                 colors: [
//                                   Color(0xFF22013A),
//                                   Color(0xFF5C3600)
//                                 ]),
//                             borderRadius:
//                                 BorderRadius.circular(6),
//                           ),
//                           child: item.thumbnail != null
//                               ? ClipRRect(
//                                   borderRadius:
//                                       BorderRadius.circular(
//                                           6),
//                                   child: Image.network(
//                                     item.thumbnail!,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (_,
//                                             __,
//                                             ___) =>
//                                         const Center(
//                                             child: Text(
//                                                 "📚",
//                                                 style: TextStyle(
//                                                     fontSize:
//                                                         14))),
//                                   ),
//                                 )
//                               : const Center(
//                                   child: Text("📚",
//                                       style: TextStyle(
//                                           fontSize: 14))),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment:
//                                 CrossAxisAlignment.start,
//                             children: [
//                               Text(item.title,
//                                   maxLines: 2,
//                                   overflow:
//                                       TextOverflow.ellipsis,
//                                   style: const TextStyle(
//                                       fontSize: 12,
//                                       fontWeight:
//                                           FontWeight.w700,
//                                       color:
//                                           Color(0xFF1A1228))),
//                               if (item.instructor != null)
//                                 Text(item.instructor!,
//                                     style: const TextStyle(
//                                         fontSize: 11,
//                                         color:
//                                             Color(0xFFAA94CC))),
//                             ],
//                           ),
//                         ),
//                         Text("\$${item.price}",
//                             style: const TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228))),
//                       ],
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//             Container(
//                 height: 1,
//                 color: const Color(0xFFF5F0FC),
//                 margin: const EdgeInsets.only(top: 4)),
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 16, vertical: 10),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment:
//                         MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text("Original price",
//                           style: TextStyle(
//                               fontSize: 13,
//                               color: Color(0xFF6B7280))),
//                       Text(
//                           "\$${widget.cartOriginalTotal.toStringAsFixed(2)}",
//                           style: const TextStyle(
//                               fontSize: 13,
//                               color: Color(0xFF6B7280))),
//                     ],
//                   ),
//                   if (discountPercent > 0) ...[
//                     const SizedBox(height: 6),
//                     Row(
//                       mainAxisAlignment:
//                           MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text("Discount",
//                             style: TextStyle(
//                                 fontSize: 13,
//                                 color: Color(0xFF6B7280))),
//                         Text("−$discountPercent% off",
//                             style: const TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                                 color: Color(0xFF059669))),
//                       ],
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 16, vertical: 12),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xFFF5F0FF),
//                     Color(0xFFFAF8FF)
//                   ],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(16),
//                   bottomRight: Radius.circular(16),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment:
//                     MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text("Total",
//                       style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF1A1228))),
//                   Text(
//                     "\$${widget.cartTotal.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF6B21A8),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ] else ...[
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: const BoxDecoration(
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(16),
//                   bottomRight: Radius.circular(16),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment:
//                     MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text("Total",
//                       style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                           color: Color(0xFF1A1228))),
//                   Text(
//                     "\$${widget.cartTotal.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF6B21A8),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//           // Trust badge
//           Container(
//             padding: const EdgeInsets.symmetric(
//                 vertical: 10, horizontal: 16),
//             decoration: const BoxDecoration(
//               color: Color(0xFFFAFAFA),
//               border: Border(
//                   top: BorderSide(color: Color(0xFFF0EBF9))),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(16),
//                 bottomRight: Radius.circular(16),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Icon(Icons.shield_outlined,
//                     size: 13, color: Color(0xFFAA94CC)),
//                 SizedBox(width: 6),
//                 Text("Manually verified by ITechSkill",
//                     style: TextStyle(
//                         fontSize: 11,
//                         color: Color(0xFFAA94CC))),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── SUCCESS SCREEN ──
//   Widget _buildSuccessScreen() {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3FA),
//       body: Center(
//         child: Container(
//           margin: const EdgeInsets.all(20),
//           padding: const EdgeInsets.all(40),
//           constraints: const BoxConstraints(maxWidth: 500),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.black.withOpacity(0.08),
//                   blurRadius: 20,
//                   offset: const Offset(0, 4))
//             ],
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 80,
//                 height: 80,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [
//                       Color(0xFF059669),
//                       Color(0xFF34D399)
//                     ],
//                   ),
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                         color: const Color(0xFF059669)
//                             .withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 4)
//                   ],
//                 ),
//                 child: const Icon(Icons.check,
//                     size: 40, color: Colors.white),
//               ),
//               const SizedBox(height: 20),
//               const Text(
//                 "Order Submitted! 🎉",
//                 style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.w800,
//                     color: Color(0xFF1A1228)),
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 _proofMode == "whatsapp"
//                     ? "WhatsApp has opened with your order details. Please attach your payment screenshot and send it. Our team will activate your enrollment once verified."
//                     : "Your payment proof has been received. You'll get confirmation once your enrollment is approved — usually within a few hours.",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                     fontSize: 14,
//                     color: Color(0xFF6B7280),
//                     height: 1.6),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: const [
//                   Icon(Icons.access_time,
//                       size: 13, color: Color(0xFFAA94CC)),
//                   SizedBox(width: 4),
//                   Text("Reviewed within a few hours",
//                       style: TextStyle(
//                           fontSize: 12,
//                           color: Color(0xFFAA94CC))),
//                   SizedBox(width: 20),
//                   Icon(Icons.shield_outlined,
//                       size: 13, color: Color(0xFFAA94CC)),
//                   SizedBox(width: 4),
//                   Text("Verified by ITechSkill",
//                       style: TextStyle(
//                           fontSize: 12,
//                           color: Color(0xFFAA94CC))),
//                 ],
//               ),
//               const SizedBox(height: 28),
//               _GradientButton(
//                 label: "Go to Dashboard →",
//                 onPressed: () => Navigator.pop(context),
//                 colors: const [
//                   Color(0xFF6B21A8),
//                   Color(0xFF9333EA)
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── ERROR BOX ──
//   Widget _buildErrorBox(String message) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFEF2F2),
//         border: Border.all(color: const Color(0xFFFECACA)),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           const Text("⚠️ ",
//               style: TextStyle(fontSize: 13)),
//           Expanded(
//             child: Text(message,
//                 style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xFFDC2626))),
//           ),
//         ],
//       ),
//     );
//   }

//   // ==================== HANDLERS ====================
//   Future<void> _handleLogin() async {
//     setState(() {
//       _authError = "";
//       _authLoading = true;
//     });
//     if (_loginEmailCtrl.text.trim().isEmpty ||
//         _loginPassCtrl.text.isEmpty) {
//       setState(() {
//         _authError = "Please fill in all fields.";
//         _authLoading = false;
//       });
//       return;
//     }
//     await Future.delayed(const Duration(seconds: 1));
//     setState(() {
//       _currentUser = {
//         "name": _loginEmailCtrl.text.split('@')[0],
//         "email": _loginEmailCtrl.text.trim(),
//       };
//       _authLoading = false;
//     });
//   }

//   Future<void> _handleRegister() async {
//     setState(() {
//       _authError = "";
//       _authLoading = true;
//     });
//     if (_regNameCtrl.text.isEmpty ||
//         _regEmailCtrl.text.isEmpty ||
//         _regPassCtrl.text.isEmpty ||
//         _regConfirmCtrl.text.isEmpty) {
//       setState(() {
//         _authError = "Please fill in all required fields.";
//         _authLoading = false;
//       });
//       return;
//     }
//     if (_regPassCtrl.text != _regConfirmCtrl.text) {
//       setState(() {
//         _authError = "Passwords do not match.";
//         _authLoading = false;
//       });
//       return;
//     }
//     if (_regPassCtrl.text.length < 6) {
//       setState(() {
//         _authError =
//             "Password must be at least 6 characters.";
//         _authLoading = false;
//       });
//       return;
//     }
//     await Future.delayed(const Duration(seconds: 1));
//     setState(() {
//       _currentUser = {
//         "name": _regNameCtrl.text,
//         "email": _regEmailCtrl.text.trim(),
//       };
//       _authLoading = false;
//     });
//   }

//   void _handleLogout() {
//     setState(() {
//       _currentUser = null;
//       _selectedMethod = null;
//       _screenshot = null;
//       _screenshotPath = null;
//       _agreed = false;
//       _loginEmailCtrl.clear();
//       _loginPassCtrl.clear();
//       _regNameCtrl.clear();
//       _regEmailCtrl.clear();
//       _regPhoneCtrl.clear();
//       _regPassCtrl.clear();
//       _regConfirmCtrl.clear();
//     });
//   }

//   void _handleCopy(String value, String key) {
//     Clipboard.setData(ClipboardData(text: value));
//     setState(() => _copiedKey = key);
//     Future.delayed(const Duration(seconds: 2), () {
//       if (mounted) setState(() => _copiedKey = null);
//     });
//   }

//   Future<void> _pickScreenshot() async {
//     final picker = ImagePicker();
//     final picked =
//         await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _screenshot = File(picked.path);
//         _screenshotPath = picked.path;
//       });
//     }
//   }

//   String _buildWAMessage() {
//     final courses =
//         widget.cartItems.map((c) => "• ${c.title}").join("\n");
//     return Uri.encodeComponent(
//       "Hi ITechSkill! 👋\n\nI have made payment for:\n$courses\n\nPayment Method: ${_selectedMethod ?? '—'}\nTotal: \$${widget.cartTotal.toStringAsFixed(2)}\nName: ${_currentUser?['name'] ?? '—'}\n\nPlease find my payment screenshot attached.",
//     );
//   }

//   Future<void> _handleSubmit() async {
//     setState(() => _error = "");

//     if (_selectedMethod == null) {
//       setState(
//           () => _error = "Please select a payment method.");
//       return;
//     }

//     if (_proofMode == "whatsapp") {
//       if (!_agreed) {
//         setState(() =>
//             _error = "Please confirm and agree to the terms.");
//         return;
//       }
//       final waUrl =
//           "https://wa.me/$_whatsappNumber?text=${_buildWAMessage()}";
//       if (await canLaunchUrl(Uri.parse(waUrl))) {
//         await launchUrl(Uri.parse(waUrl),
//             mode: LaunchMode.externalApplication);
//       }
//       widget.clearCart();
//       setState(() => _success = true);
//       return;
//     }

//     if (_screenshot == null) {
//       setState(() =>
//           _error = "Please upload your payment screenshot.");
//       return;
//     }
//     if (!_agreed) {
//       setState(() =>
//           _error = "Please confirm and agree to the terms.");
//       return;
//     }

//     setState(() => _submitting = true);
//     await Future.delayed(const Duration(seconds: 2));
//     widget.clearCart();
//     setState(() {
//       _submitting = false;
//       _success = true;
//     });
//   }
// }

// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:itechskill_app/services/api_service.dart';

// // ==================== MODELS ====================
// class PaymentMethod {
//   final String id;
//   final String label;
//   final Color accentColor;
//   final Color bgLight;
//   final List<PaymentDetail> details;
//   final Widget Function() logoBuilder;

//   PaymentMethod({
//     required this.id,
//     required this.label,
//     required this.accentColor,
//     required this.bgLight,
//     required this.details,
//     required this.logoBuilder,
//   });
// }

// class PaymentDetail {
//   final String label;
//   final String value;
//   PaymentDetail({required this.label, required this.value});
// }

// class CourseItem {
//   final String id;
//   final String title;
//   final String price;
//   final String? thumbnail;
//   final String? instructor;

//   CourseItem({
//     required this.id,
//     required this.title,
//     required this.price,
//     this.thumbnail,
//     this.instructor,
//   });
// }

// // ==================== LOGO WIDGETS ====================
// class JazzCashLogo extends StatelessWidget {
//   const JazzCashLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFFCC0000),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           const Center(
//             child: Text(
//               'JAZZ',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 6,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 3,
//             left: 0,
//             right: 0,
//             child: const Center(
//               child: Text(
//                 'Cash',
//                 style: TextStyle(
//                   color: Color(0xFFFFD700),
//                   fontSize: 8,
//                   fontWeight: FontWeight.w900,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class EasypaisaLogo extends StatelessWidget {
//   const EasypaisaLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFF00A550),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           Positioned(
//             left: 6,
//             top: 6,
//             child: Container(
//               width: 14,
//               height: 14,
//               decoration: const BoxDecoration(
//                 color: Color(0xFFFFD700),
//                 shape: BoxShape.circle,
//               ),
//               child: const Center(
//                 child: Text(
//                   'e',
//                   style: TextStyle(
//                     color: Color(0xFF00A550),
//                     fontSize: 9,
//                     fontWeight: FontWeight.w900,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             right: 5,
//             top: 3,
//             child: const Text(
//               'easy',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 5.5,
//                 fontWeight: FontWeight.w800,
//               ),
//             ),
//           ),
//           Positioned(
//             right: 5,
//             bottom: 3,
//             child: const Text(
//               'paisa',
//               style: TextStyle(
//                 color: Color(0xFFFFD700),
//                 fontSize: 6.5,
//                 fontWeight: FontWeight.w900,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class HBLLogo extends StatelessWidget {
//   const HBLLogo({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 52,
//       height: 26,
//       decoration: BoxDecoration(
//         color: const Color(0xFF003087),
//         borderRadius: BorderRadius.circular(5),
//       ),
//       child: Stack(
//         children: [
//           const Center(
//             child: Text(
//               'HBL',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 9,
//                 fontWeight: FontWeight.w900,
//                 letterSpacing: 2,
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: 3,
//             left: 0,
//             right: 0,
//             child: const Center(
//               child: Text(
//                 'BANK',
//                 style: TextStyle(
//                   color: Color(0xFFC8A84B),
//                   fontSize: 5,
//                   fontWeight: FontWeight.w600,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ==================== STYLED INPUT FIELD ====================
// class _InputField extends StatelessWidget {
//   final IconData icon;
//   final String placeholder;
//   final TextEditingController controller;
//   final Widget? suffixWidget;
//   final bool obscureText;
//   final TextInputType? keyboardType;

//   const _InputField({
//     Key? key,
//     required this.icon,
//     required this.placeholder,
//     required this.controller,
//     this.suffixWidget,
//     this.obscureText = false,
//     this.keyboardType,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 4,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 14),
//             child: Icon(icon, size: 16, color: const Color(0xFFAA94CC)),
//           ),
//           Expanded(
//             child: TextField(
//               controller: controller,
//               obscureText: obscureText,
//               keyboardType: keyboardType,
//               decoration: InputDecoration(
//                 hintText: placeholder,
//                 hintStyle: const TextStyle(
//                   color: Color(0xFFBDB5CC),
//                   fontSize: 14,
//                 ),
//                 border: InputBorder.none,
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 13,
//                 ),
//               ),
//               style: const TextStyle(fontSize: 14, color: Color(0xFF1A1228)),
//             ),
//           ),
//           if (suffixWidget != null)
//             Padding(
//               padding: const EdgeInsets.only(right: 10),
//               child: suffixWidget!,
//             ),
//         ],
//       ),
//     );
//   }
// }

// // ==================== STEP BADGE ====================
// class _StepBadge extends StatelessWidget {
//   final String number;
//   final bool active;
//   final bool done;

//   const _StepBadge({
//     Key? key,
//     required this.number,
//     required this.active,
//     required this.done,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 32,
//       height: 32,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: done
//             ? null
//             : (active
//                   ? const LinearGradient(
//                       colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     )
//                   : null),
//         color: done
//             ? const Color(0xFF059669)
//             : (active ? null : const Color(0xFFEDE9F8)),
//         boxShadow: active || done
//             ? [
//                 BoxShadow(
//                   color:
//                       (done ? const Color(0xFF059669) : const Color(0xFF7C3AED))
//                           .withOpacity(0.3),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ]
//             : null,
//       ),
//       child: Center(
//         child: done
//             ? const Icon(Icons.check, color: Colors.white, size: 16)
//             : Text(
//                 number,
//                 style: TextStyle(
//                   color: active ? Colors.white : const Color(0xFFAA94CC),
//                   fontSize: 14,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//       ),
//     );
//   }
// }

// // ==================== GRADIENT BUTTON ====================
// class _GradientButton extends StatelessWidget {
//   final String label;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final List<Color> colors;
//   final IconData? leadingIcon;

//   const _GradientButton({
//     Key? key,
//     required this.label,
//     this.onPressed,
//     this.isLoading = false,
//     this.colors = const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//     this.leadingIcon,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: (onPressed == null || isLoading) ? null : onPressed,
//       child: Container(
//         width: double.infinity,
//         height: 50,
//         decoration: BoxDecoration(
//           gradient: (onPressed == null || isLoading)
//               ? null
//               : LinearGradient(
//                   colors: colors,
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//           color: (onPressed == null || isLoading)
//               ? const Color(0xFFD1C4E9)
//               : null,
//           borderRadius: BorderRadius.circular(10),
//           boxShadow: (onPressed != null && !isLoading)
//               ? [
//                   BoxShadow(
//                     color: colors.first.withOpacity(0.4),
//                     blurRadius: 12,
//                     offset: const Offset(0, 4),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Center(
//           child: isLoading
//               ? const SizedBox(
//                   width: 20,
//                   height: 20,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2.5,
//                     color: Colors.white,
//                   ),
//                 )
//               : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     if (leadingIcon != null) ...[
//                       Icon(leadingIcon, size: 16, color: Colors.white),
//                       const SizedBox(width: 8),
//                     ],
//                     Text(
//                       label,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 15,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 0.3,
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

// // ==================== MAIN CHECKOUT PAGE ====================
// class CheckoutPage extends StatefulWidget {
//   final List<CourseItem> cartItems;
//   final double cartTotal;
//   final double cartOriginalTotal;
//   final VoidCallback clearCart;

//   const CheckoutPage({
//     Key? key,
//     required this.cartItems,
//     required this.cartTotal,
//     required this.cartOriginalTotal,
//     required this.clearCart,
//   }) : super(key: key);

//   @override
//   State<CheckoutPage> createState() => _CheckoutPageState();
// }

// class _CheckoutPageState extends State<CheckoutPage> {
//   // Controllers
//   final _loginEmailCtrl = TextEditingController();
//   final _loginPassCtrl = TextEditingController();
//   final _regNameCtrl = TextEditingController();
//   final _regEmailCtrl = TextEditingController();
//   final _regPhoneCtrl = TextEditingController();
//   final _regPassCtrl = TextEditingController();
//   final _regConfirmCtrl = TextEditingController();
//   final _txIdCtrl = TextEditingController();

//   // Auth state
//   Map<String, dynamic>? _currentUser;
//   String _authTab = "login";
//   bool _authLoading = false;
//   String _authError = "";
//   bool _showPass = false;
//   bool _showPass2 = false;

//   // Checkout state
//   String? _selectedMethod;
//   File? _screenshot;
//   String? _screenshotPath;
//   bool _agreed = false;
//   bool _submitting = false;
//   bool _success = false;
//   String _error = "";
//   String? _copiedKey;
//   bool _summaryOpen = true;
//   String _proofMode = "upload";

//   final String _whatsappNumber = "923485896082";

//   final List<PaymentMethod> _paymentMethods = [
//     PaymentMethod(
//       id: "JazzCash",
//       label: "JazzCash",
//       accentColor: const Color(0xFFCC0000),
//       bgLight: const Color(0xFFFFF5F5),
//       details: [
//         PaymentDetail(label: "Account Number", value: "03309998880"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill"),
//       ],
//       logoBuilder: () => const JazzCashLogo(),
//     ),
//     PaymentMethod(
//       id: "Easypaisa",
//       label: "Easypaisa",
//       accentColor: const Color(0xFF00A550),
//       bgLight: const Color(0xFFF0FDF4),
//       details: [
//         PaymentDetail(label: "Account Number", value: "03309998880"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill"),
//       ],
//       logoBuilder: () => const EasypaisaLogo(),
//     ),
//     PaymentMethod(
//       id: "BankTransfer",
//       label: "Bank Transfer",
//       accentColor: const Color(0xFF003087),
//       bgLight: const Color(0xFFEFF6FF),
//       details: [
//         PaymentDetail(label: "Bank Name", value: "HBL"),
//         PaymentDetail(label: "Account No", value: "1234-5678-9012"),
//         PaymentDetail(label: "IBAN", value: "PK36HABB0000001123456702"),
//         PaymentDetail(label: "Branch Code", value: "0429"),
//         PaymentDetail(label: "Account Name", value: "ITechSkill Pvt Ltd"),
//       ],
//       logoBuilder: () => const HBLLogo(),
//     ),
//   ];

//   bool get isLoggedIn => _currentUser != null;
//   bool get stepTwoActive => isLoggedIn;
//   bool get stepThreeActive => isLoggedIn && _selectedMethod != null;
//   bool get stepFourActive =>
//       isLoggedIn &&
//       _selectedMethod != null &&
//       (_proofMode == "whatsapp" || _screenshot != null);

//   double get progressPct {
//     if (!isLoggedIn) return 10;
//     if (_selectedMethod == null) return 30;
//     if (_screenshot == null && _proofMode == "upload") return 60;
//     if (!_agreed) return 80;
//     return 100;
//   }

//   int get discountPercent {
//     if (widget.cartOriginalTotal > 0) {
//       return ((1 - widget.cartTotal / widget.cartOriginalTotal) * 100).round();
//     }
//     return 0;
//   }

//   PaymentMethod? get activeMethod {
//     if (_selectedMethod == null) return null;
//     return _paymentMethods.firstWhere(
//       (m) => m.id == _selectedMethod,
//       orElse: () => _paymentMethods[0],
//     );
//   }

//   @override
//   void dispose() {
//     _loginEmailCtrl.dispose();
//     _loginPassCtrl.dispose();
//     _regNameCtrl.dispose();
//     _regEmailCtrl.dispose();
//     _regPhoneCtrl.dispose();
//     _regPassCtrl.dispose();
//     _regConfirmCtrl.dispose();
//     _txIdCtrl.dispose();
//     super.dispose();
//   }

//   // ==================== BUILD ====================
//   @override
//   Widget build(BuildContext context) {
//     if (_success) return _buildSuccessScreen();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3FA),
//       body: Column(
//         children: [
//           _buildHeader(),
//           _buildProgressBar(),
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//               child: Column(
//                 children: [
//                   _buildStep1Account(),
//                   const SizedBox(height: 12),
//                   _buildStep2PaymentMethod(),
//                   const SizedBox(height: 12),
//                   if (activeMethod != null) ...[
//                     _buildPaymentDetails(),
//                     const SizedBox(height: 12),
//                   ],
//                   _buildStep3SendProof(),
//                   const SizedBox(height: 12),
//                   _buildStep4Confirm(),
//                   const SizedBox(height: 12),
//                   _buildOrderSummary(),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── HEADER ──
//   Widget _buildHeader() {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(bottom: BorderSide(color: Color(0xFFEDE9F8))),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//       child: Row(
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF4A1272), Color(0xFF9333EA)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     'i',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w900,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 6),
//               const Text(
//                 'ITechSkill',
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w800,
//                   color: Color(0xFF2D1B4E),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//             decoration: BoxDecoration(
//               color: const Color(0xFFF3E8FF),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               'Checkout',
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF7C3AED),
//               ),
//             ),
//           ),
//           const Spacer(),
//           if (isLoggedIn)
//             Container(
//               margin: const EdgeInsets.only(right: 8),
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFF3E8FF),
//                 borderRadius: BorderRadius.circular(20),
//                 border: Border.all(color: const Color(0xFFE9D5FF)),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 20,
//                     height: 20,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//                       ),
//                       shape: BoxShape.circle,
//                     ),
//                     child: Center(
//                       child: Text(
//                         (_currentUser?['name'] ?? 'U')[0].toUpperCase(),
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 10,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 4),
//                   Text(
//                     _currentUser?['name'] ?? '',
//                     style: const TextStyle(
//                       fontSize: 11,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF7C3AED),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           OutlinedButton.icon(
//             onPressed: () => Navigator.pop(context),
//             icon: const Icon(
//               Icons.arrow_back_ios_new,
//               size: 12,
//               color: Color(0xFF7C3AED),
//             ),
//             label: const Text(
//               'Back',
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF7C3AED),
//               ),
//             ),
//             style: OutlinedButton.styleFrom(
//               side: const BorderSide(color: Color(0xFFDDD6FE)),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── PROGRESS BAR ──
//   Widget _buildProgressBar() {
//     return Container(
//       height: 3,
//       color: const Color(0xFFEDE9F8),
//       child: FractionallySizedBox(
//         widthFactor: progressPct / 100,
//         alignment: Alignment.centerLeft,
//         child: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ── STEP CARD SHELL ──
//   Widget _buildStepCard({
//     required String number,
//     required bool active,
//     required bool done,
//     required String title,
//     required String subtitle,
//     required Widget body,
//     double opacity = 1.0,
//   }) {
//     return Opacity(
//       opacity: opacity,
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: active ? const Color(0xFFDDD6FE) : const Color(0xFFF0EBF9),
//             width: 1.5,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.04),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
//               child: Row(
//                 children: [
//                   _StepBadge(number: number, active: active, done: done),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           title,
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                             color: Color(0xFF1A1228),
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         Text(
//                           subtitle,
//                           style: const TextStyle(
//                             fontSize: 11,
//                             color: Color(0xFFAA94CC),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(height: 1, color: const Color(0xFFF5F0FC)),
//             Padding(padding: const EdgeInsets.all(16), child: body),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── STEP 1: ACCOUNT ──
//   Widget _buildStep1Account() {
//     return _buildStepCard(
//       number: "1",
//       active: !isLoggedIn,
//       done: isLoggedIn,
//       title: isLoggedIn
//           ? "Signed in as ${_currentUser?['name'] ?? _currentUser?['email']}"
//           : "Sign In or Create Account",
//       subtitle: isLoggedIn
//           ? "You're all set — proceed to payment below"
//           : "Required to complete your order",
//       body: isLoggedIn ? _buildLoggedInBox() : _buildAuthForms(),
//     );
//   }

//   Widget _buildLoggedInBox() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0FDF4),
//         border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
//               ),
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: Text(
//                 (_currentUser?['name'] ?? 'U')[0].toUpperCase(),
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w800,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _currentUser?['name'] ?? '',
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: Color(0xFF166534),
//                   ),
//                 ),
//                 Text(
//                   _currentUser?['email'] ?? '',
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: Color(0xFF15803D),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           TextButton(
//             onPressed: _handleLogout,
//             style: TextButton.styleFrom(
//               side: const BorderSide(color: Color(0xFF86EFAC)),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(6),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             ),
//             child: const Text(
//               'Sign out',
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF166534),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAuthForms() {
//     return Column(
//       children: [
//         Container(
//           decoration: BoxDecoration(
//             color: const Color(0xFFF5F3FA),
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: const Color(0xFFEDE9F8)),
//           ),
//           padding: const EdgeInsets.all(4),
//           child: Row(
//             children: [
//               Expanded(child: _buildAuthTabBtn("login", "Sign In")),
//               Expanded(child: _buildAuthTabBtn("register", "Create Account")),
//             ],
//           ),
//         ),
//         const SizedBox(height: 14),
//         if (_authTab == "login") _buildLoginForm(),
//         if (_authTab == "register") _buildRegisterForm(),
//       ],
//     );
//   }

//   Widget _buildAuthTabBtn(String tab, String label) {
//     final isActive = _authTab == tab;
//     return GestureDetector(
//       onTap: () => setState(() {
//         _authTab = tab;
//         _authError = "";
//       }),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         decoration: BoxDecoration(
//           color: isActive ? Colors.white : Colors.transparent,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: isActive
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.06),
//                     blurRadius: 6,
//                     offset: const Offset(0, 1),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Center(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w700,
//               color: isActive
//                   ? const Color(0xFF6B21A8)
//                   : const Color(0xFF9CA3AF),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLoginForm() {
//     return Column(
//       children: [
//         _InputField(
//           icon: Icons.email_outlined,
//           placeholder: "Email address",
//           controller: _loginEmailCtrl,
//           keyboardType: TextInputType.emailAddress,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Password",
//           controller: _loginPassCtrl,
//           obscureText: !_showPass,
//           suffixWidget: GestureDetector(
//             onTap: () => setState(() => _showPass = !_showPass),
//             child: Icon(
//               _showPass
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         if (_authError.isNotEmpty) ...[
//           const SizedBox(height: 10),
//           _buildErrorBox(_authError),
//         ],
//         const SizedBox(height: 12),
//         _GradientButton(
//           label: "Sign In & Continue →",
//           onPressed: _handleLogin,
//           isLoading: _authLoading,
//           colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//         ),
//       ],
//     );
//   }

//   Widget _buildRegisterForm() {
//     return Column(
//       children: [
//         _InputField(
//           icon: Icons.person_outline,
//           placeholder: "Full name",
//           controller: _regNameCtrl,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.email_outlined,
//           placeholder: "Email address",
//           controller: _regEmailCtrl,
//           keyboardType: TextInputType.emailAddress,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.phone_outlined,
//           placeholder: "Phone number (optional)",
//           controller: _regPhoneCtrl,
//           keyboardType: TextInputType.phone,
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Password",
//           controller: _regPassCtrl,
//           obscureText: !_showPass,
//           suffixWidget: GestureDetector(
//             onTap: () => setState(() => _showPass = !_showPass),
//             child: Icon(
//               _showPass
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.lock_outline,
//           placeholder: "Confirm password",
//           controller: _regConfirmCtrl,
//           obscureText: !_showPass2,
//           suffixWidget: GestureDetector(
//             onTap: () => setState(() => _showPass2 = !_showPass2),
//             child: Icon(
//               _showPass2
//                   ? Icons.visibility_off_outlined
//                   : Icons.visibility_outlined,
//               size: 16,
//               color: const Color(0xFFAA94CC),
//             ),
//           ),
//         ),
//         if (_authError.isNotEmpty) ...[
//           const SizedBox(height: 10),
//           _buildErrorBox(_authError),
//         ],
//         const SizedBox(height: 12),
//         _GradientButton(
//           label: "Create Account & Continue →",
//           onPressed: _handleRegister,
//           isLoading: _authLoading,
//           colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//         ),
//       ],
//     );
//   }

//   // ── STEP 2: PAYMENT METHOD ──
//   Widget _buildStep2PaymentMethod() {
//     return _buildStepCard(
//       number: "2",
//       active: stepTwoActive && _selectedMethod == null,
//       done: _selectedMethod != null,
//       title: "Choose Payment Method",
//       subtitle: stepTwoActive
//           ? "Select how you'd like to pay"
//           : "Sign in first to continue",
//       opacity: stepTwoActive ? 1.0 : 0.45,
//       body: Row(
//         children: _paymentMethods.map((method) {
//           final isSelected = _selectedMethod == method.id;
//           return Expanded(
//             child: GestureDetector(
//               onTap: stepTwoActive
//                   ? () => setState(() {
//                       _selectedMethod = method.id;
//                       _error = "";
//                     })
//                   : null,
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 margin: const EdgeInsets.symmetric(horizontal: 3),
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 10,
//                   horizontal: 4,
//                 ),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: isSelected
//                         ? method.accentColor
//                         : const Color(0xFFE5E7EB),
//                     width: 2,
//                   ),
//                   borderRadius: BorderRadius.circular(10),
//                   color: isSelected ? method.bgLight : Colors.white,
//                   boxShadow: isSelected
//                       ? [
//                           BoxShadow(
//                             color: method.accentColor.withOpacity(0.15),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ]
//                       : null,
//                 ),
//                 child: Column(
//                   children: [
//                     method.logoBuilder(),
//                     const SizedBox(height: 6),
//                     Text(
//                       method.label,
//                       style: TextStyle(
//                         fontSize: 9,
//                         fontWeight: FontWeight.w700,
//                         color: isSelected
//                             ? method.accentColor
//                             : const Color(0xFF6B7280),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // ── PAYMENT DETAILS ──
//   Widget _buildPaymentDetails() {
//     final method = activeMethod!;
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: method.accentColor.withOpacity(0.3),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: method.accentColor.withOpacity(0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
//             child: Row(
//               children: [
//                 _StepBadge(number: "2", active: false, done: true),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           children: [
//                             const TextSpan(
//                               text: "Send ",
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228),
//                               ),
//                             ),
//                             TextSpan(
//                               text: "\$${widget.cartTotal.toStringAsFixed(2)}",
//                               style: TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
//                                 color: method.accentColor,
//                               ),
//                             ),
//                             TextSpan(
//                               text: " via ${method.label}",
//                               style: const TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w700,
//                                 color: Color(0xFF1A1228),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const Text(
//                         "Copy the details",
//                         style: TextStyle(
//                           fontSize: 11,
//                           color: Color(0xFFAA94CC),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(height: 1, color: const Color(0xFFF5F0FC)),
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: Column(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: method.accentColor.withOpacity(0.2),
//                       width: 1.5,
//                     ),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Column(
//                     children: method.details.asMap().entries.map((e) {
//                       final i = e.key;
//                       final d = e.value;
//                       final copyKey = "${method.id}-$i";
//                       return Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 10,
//                           vertical: 9,
//                         ),
//                         decoration: BoxDecoration(
//                           border: i < method.details.length - 1
//                               ? const Border(
//                                   bottom: BorderSide(color: Color(0xFFF3F4F6)),
//                                 )
//                               : null,
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               d.label,
//                               style: const TextStyle(
//                                 fontSize: 11,
//                                 color: Color(0xFF6B7280),
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   d.value,
//                                   style: const TextStyle(
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w700,
//                                     color: Color(0xFF1A1228),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 6),
//                                 GestureDetector(
//                                   onTap: () => _handleCopy(d.value, copyKey),
//                                   child: AnimatedContainer(
//                                     duration: const Duration(milliseconds: 200),
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 7,
//                                       vertical: 3,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: _copiedKey == copyKey
//                                           ? const Color(0xFFD1FAE5)
//                                           : const Color(0xFFF3F4F6),
//                                       borderRadius: BorderRadius.circular(5),
//                                     ),
//                                     child: Row(
//                                       children: [
//                                         Icon(
//                                           _copiedKey == copyKey
//                                               ? Icons.check
//                                               : Icons.copy,
//                                           size: 10,
//                                           color: _copiedKey == copyKey
//                                               ? const Color(0xFF059669)
//                                               : const Color(0xFF6B7280),
//                                         ),
//                                         const SizedBox(width: 3),
//                                         Text(
//                                           _copiedKey == copyKey
//                                               ? "Copied"
//                                               : "Copy",
//                                           style: TextStyle(
//                                             fontSize: 10,
//                                             fontWeight: FontWeight.w600,
//                                             color: _copiedKey == copyKey
//                                                 ? const Color(0xFF059669)
//                                                 : const Color(0xFF6B7280),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 8,
//                     horizontal: 10,
//                   ),
//                   decoration: BoxDecoration(
//                     color: method.accentColor,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Text("💳 ", style: TextStyle(fontSize: 12)),
//                       const Text(
//                         "Send exactly: ",
//                         style: TextStyle(fontSize: 12, color: Colors.white),
//                       ),
//                       Text(
//                         "\$${widget.cartTotal.toStringAsFixed(2)}",
//                         style: const TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFFBEB),
//                     border: Border.all(color: const Color(0xFFFCD34D)),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Text(
//                     "⚠️ Send exact amount. Include name/phone in transfer note.",
//                     style: TextStyle(fontSize: 10, color: Color(0xFFB45309)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STEP 3: SEND PROOF ──
//   Widget _buildStep3SendProof() {
//     return _buildStepCard(
//       number: "3",
//       active: stepThreeActive,
//       done: stepFourActive,
//       title: "Send Payment Proof",
//       subtitle: !stepTwoActive
//           ? "Sign in first"
//           : !stepThreeActive
//           ? "Select a payment method first"
//           : "Choose how to send your screenshot",
//       opacity: stepThreeActive ? 1.0 : 0.45,
//       body: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: _buildProofTab(
//                   "upload",
//                   "Upload",
//                   Icons.cloud_upload_outlined,
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: _buildProofTab(
//                   "whatsapp",
//                   "WhatsApp",
//                   Icons.chat_bubble_outline,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           if (_proofMode == "upload") _buildUploadSection(),
//           if (_proofMode == "whatsapp") _buildWhatsAppSection(),
//         ],
//       ),
//     );
//   }

//   Widget _buildProofTab(String mode, String label, IconData icon) {
//     final isActive = _proofMode == mode;
//     final isWA = mode == "whatsapp";
//     return GestureDetector(
//       onTap: stepThreeActive
//           ? () => setState(() {
//               _proofMode = mode;
//               if (mode == "whatsapp") {
//                 _screenshot = null;
//                 _screenshotPath = null;
//               }
//               _error = "";
//             })
//           : null,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(vertical: 9),
//         decoration: BoxDecoration(
//           border: Border.all(
//             color: isActive
//                 ? (isWA ? const Color(0xFF25D366) : const Color(0xFF7C3AED))
//                 : const Color(0xFFE5E7EB),
//             width: 1.5,
//           ),
//           borderRadius: BorderRadius.circular(10),
//           color: isActive
//               ? (isWA ? const Color(0xFFF0FDF4) : const Color(0xFFF5F0FF))
//               : Colors.white,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               icon,
//               size: 14,
//               color: isActive
//                   ? (isWA ? const Color(0xFF16A34A) : const Color(0xFF7C3AED))
//                   : const Color(0xFF9CA3AF),
//             ),
//             const SizedBox(width: 5),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: isActive
//                     ? (isWA ? const Color(0xFF16A34A) : const Color(0xFF7C3AED))
//                     : const Color(0xFF9CA3AF),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildUploadSection() {
//     return Column(
//       children: [
//         GestureDetector(
//           onTap: _pickScreenshot,
//           child: Container(
//             width: double.infinity,
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: _screenshotPath != null
//                     ? const Color(0xFF059669)
//                     : const Color(0xFFDDD6FE),
//                 width: 2,
//               ),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: _screenshotPath != null
//                 ? Stack(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: Image.file(
//                           File(_screenshotPath!),
//                           height: 160,
//                           width: double.infinity,
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                       Positioned.fill(
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.black.withOpacity(0.4),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: const Center(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(
//                                   Icons.cloud_upload,
//                                   color: Colors.white,
//                                   size: 22,
//                                 ),
//                                 SizedBox(height: 4),
//                                 Text(
//                                   "Change",
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 11,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   )
//                 : Container(
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 24,
//                       horizontal: 16,
//                     ),
//                     child: Column(
//                       children: [
//                         Container(
//                           width: 44,
//                           height: 44,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFF5F0FF),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: const Icon(
//                             Icons.cloud_upload_outlined,
//                             size: 22,
//                             color: Color(0xFF9333EA),
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         const Text(
//                           "Upload screenshot",
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF4B3F6B),
//                           ),
//                         ),
//                         const SizedBox(height: 3),
//                         const Text(
//                           "JPG, PNG — max 5 MB",
//                           style: TextStyle(
//                             fontSize: 10,
//                             color: Color(0xFFAA94CC),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         _InputField(
//           icon: Icons.tag,
//           placeholder: "Transaction ID (optional)",
//           controller: _txIdCtrl,
//         ),
//       ],
//     );
//   }

//   Widget _buildWhatsAppSection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0FDF4),
//         border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 50,
//             height: 50,
//             decoration: const BoxDecoration(
//               color: Color(0xFFDCFCE7),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.chat_bubble_outline,
//               size: 26,
//               color: Color(0xFF25D366),
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             "WhatsApp will open",
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w800,
//               color: Color(0xFF166534),
//             ),
//           ),
//           const SizedBox(height: 6),
//           const Text(
//             "Attach your payment screenshot and send",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 11, color: Color(0xFF15803D)),
//           ),
//           const SizedBox(height: 10),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//             decoration: BoxDecoration(
//               color: const Color(0xFFBBF7D0),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Text(
//               "📱 03309998880",
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 color: Color(0xFF14532D),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── STEP 4: CONFIRM ──
//   Widget _buildStep4Confirm() {
//     return _buildStepCard(
//       number: "4",
//       active: stepFourActive,
//       done: false,
//       title: "Confirm & Submit",
//       subtitle: "Review and place your order",
//       opacity: stepFourActive ? 1.0 : 0.45,
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: _agreed
//                   ? const Color(0xFFF5F0FF)
//                   : const Color(0xFFFAFAFA),
//               border: Border.all(
//                 color: _agreed
//                     ? const Color(0xFFDDD6FE)
//                     : const Color(0xFFE5E7EB),
//               ),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: 20,
//                   height: 20,
//                   child: Checkbox(
//                     value: _agreed,
//                     onChanged: stepFourActive
//                         ? (v) => setState(() {
//                             _agreed = v ?? false;
//                             _error = "";
//                           })
//                         : null,
//                     activeColor: const Color(0xFF7C3AED),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     _proofMode == "upload"
//                         ? "I confirm I have sent the exact amount. I agree to Terms of Use."
//                         : "I confirm I have sent the exact amount and will send screenshot on WhatsApp.",
//                     style: const TextStyle(
//                       fontSize: 11,
//                       color: Color(0xFF4B3F6B),
//                       height: 1.4,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           if (_error.isNotEmpty) ...[
//             const SizedBox(height: 8),
//             _buildErrorBox(_error),
//           ],
//           const SizedBox(height: 12),
//           _GradientButton(
//             label: _proofMode == "whatsapp"
//                 ? "Send via WhatsApp"
//                 : "Submit Order →",
//             onPressed: (!_agreed || _submitting) ? null : _handleSubmit,
//             isLoading: _submitting,
//             colors: _proofMode == "whatsapp"
//                 ? const [Color(0xFF16A34A), Color(0xFF22C55E)]
//                 : const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//             leadingIcon: _proofMode == "whatsapp"
//                 ? Icons.chat_bubble_outline
//                 : null,
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: const [
//               Icon(Icons.shield_outlined, size: 11, color: Color(0xFFAA94CC)),
//               SizedBox(width: 4),
//               Text(
//                 "Admin-verified",
//                 style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
//               ),
//               SizedBox(width: 12),
//               Icon(Icons.access_time, size: 11, color: Color(0xFFAA94CC)),
//               SizedBox(width: 4),
//               Text(
//                 "Access in hours",
//                 style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ── ORDER SUMMARY ──
//   Widget _buildOrderSummary() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: const Color(0xFFF0EBF9)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           GestureDetector(
//             onTap: () => setState(() => _summaryOpen = !_summaryOpen),
//             child: Padding(
//               padding: const EdgeInsets.all(14),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 28,
//                     height: 28,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF3E8FF),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Icon(
//                       Icons.shopping_bag_outlined,
//                       size: 14,
//                       color: Color(0xFF7C3AED),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   const Text(
//                     "Order Summary",
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF1A1228),
//                     ),
//                   ),
//                   const SizedBox(width: 6),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 6,
//                       vertical: 2,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFF3E8FF),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Text(
//                       "${widget.cartItems.length}",
//                       style: const TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: Color(0xFF7C3AED),
//                       ),
//                     ),
//                   ),
//                   const Spacer(),
//                   Icon(
//                     _summaryOpen ? Icons.expand_less : Icons.expand_more,
//                     size: 18,
//                     color: const Color(0xFFAA94CC),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           if (_summaryOpen) ...[
//             Container(height: 1, color: const Color(0xFFF5F0FC)),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
//               child: Column(
//                 children: widget.cartItems.map((item) {
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 10),
//                     child: Row(
//                       children: [
//                         Container(
//                           width: 44,
//                           height: 34,
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [Color(0xFF22013A), Color(0xFF5C3600)],
//                             ),
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           child: item.thumbnail != null
//                               ? ClipRRect(
//                                   borderRadius: BorderRadius.circular(6),
//                                   child: Image.network(
//                                     item.thumbnail!,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (_, __, ___) => const Center(
//                                       child: Text(
//                                         "📚",
//                                         style: TextStyle(fontSize: 12),
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               : const Center(
//                                   child: Text(
//                                     "📚",
//                                     style: TextStyle(fontSize: 12),
//                                   ),
//                                 ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 item.title,
//                                 maxLines: 2,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: const TextStyle(
//                                   fontSize: 11,
//                                   fontWeight: FontWeight.w700,
//                                   color: Color(0xFF1A1228),
//                                 ),
//                               ),
//                               if (item.instructor != null)
//                                 Text(
//                                   item.instructor!,
//                                   style: const TextStyle(
//                                     fontSize: 10,
//                                     color: Color(0xFFAA94CC),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         ),
//                         Text(
//                           "\$${item.price}",
//                           style: const TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w700,
//                             color: Color(0xFF1A1228),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ),
//             Container(
//               height: 1,
//               color: const Color(0xFFF5F0FC),
//               margin: const EdgeInsets.only(top: 4),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text(
//                         "Original",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Color(0xFF6B7280),
//                         ),
//                       ),
//                       Text(
//                         "\$${widget.cartOriginalTotal.toStringAsFixed(2)}",
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: Color(0xFF6B7280),
//                         ),
//                       ),
//                     ],
//                   ),
//                   if (discountPercent > 0) ...[
//                     const SizedBox(height: 4),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           "Discount",
//                           style: TextStyle(
//                             fontSize: 12,
//                             color: Color(0xFF6B7280),
//                           ),
//                         ),
//                         Text(
//                           "−$discountPercent% off",
//                           style: const TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF059669),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color(0xFFF5F0FF), Color(0xFFFAF8FF)],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(14),
//                   bottomRight: Radius.circular(14),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Total",
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                       color: Color(0xFF1A1228),
//                     ),
//                   ),
//                   Text(
//                     "\$${widget.cartTotal.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF6B21A8),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
//             decoration: const BoxDecoration(
//               color: Color(0xFFFAFAFA),
//               border: Border(top: BorderSide(color: Color(0xFFF0EBF9))),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(14),
//                 bottomRight: Radius.circular(14),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Icon(Icons.shield_outlined, size: 11, color: Color(0xFFAA94CC)),
//                 SizedBox(width: 4),
//                 Text(
//                   "Manually verified by ITechSkill",
//                   style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── SUCCESS SCREEN ──
//   Widget _buildSuccessScreen() {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3FA),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Container(
//             padding: const EdgeInsets.all(28),
//             constraints: const BoxConstraints(maxWidth: 400),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.08),
//                   blurRadius: 20,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   width: 70,
//                   height: 70,
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [Color(0xFF059669), Color(0xFF34D399)],
//                     ),
//                     shape: BoxShape.circle,
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xFF059669).withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 4,
//                       ),
//                     ],
//                   ),
//                   child: const Icon(Icons.check, size: 35, color: Colors.white),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   "Order Submitted! 🎉",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w800,
//                     color: Color(0xFF1A1228),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   _proofMode == "whatsapp"
//                       ? "WhatsApp has opened. Attach your payment screenshot and send it."
//                       : "Your payment proof has been received. You'll get confirmation within a few hours.",
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xFF6B7280),
//                     height: 1.5,
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     Icon(Icons.access_time, size: 11, color: Color(0xFFAA94CC)),
//                     SizedBox(width: 4),
//                     Text(
//                       "Reviewed in hours",
//                       style: TextStyle(fontSize: 11, color: Color(0xFFAA94CC)),
//                     ),
//                     SizedBox(width: 16),
//                     Icon(
//                       Icons.shield_outlined,
//                       size: 11,
//                       color: Color(0xFFAA94CC),
//                     ),
//                     SizedBox(width: 4),
//                     Text(
//                       "Verified by ITechSkill",
//                       style: TextStyle(fontSize: 11, color: Color(0xFFAA94CC)),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 22),
//                 _GradientButton(
//                   label: "Go to Dashboard →",
//                   onPressed: () => Navigator.pop(context),
//                   colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ── ERROR BOX ──
//   Widget _buildErrorBox(String message) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: const Color(0xFFFEF2F2),
//         border: Border.all(color: const Color(0xFFFECACA)),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           const Text("⚠️ ", style: TextStyle(fontSize: 12)),
//           Expanded(
//             child: Text(
//               message,
//               style: const TextStyle(fontSize: 12, color: Color(0xFFDC2626)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ==================== HANDLERS ====================
//  Future<void> _handleLogin() async {
//   setState(() {
//     _authError = "";
//     _authLoading = true;
//   });
//   if (_loginEmailCtrl.text.trim().isEmpty || _loginPassCtrl.text.isEmpty) {
//     setState(() {
//       _authError = "Please fill in all fields.";
//       _authLoading = false;
//     });
//     return;
//   }
  
//   try {
//     // ✅ Real API call — saves token automatically
//     final result = await ApiService.loginUser(
//       email: _loginEmailCtrl.text.trim(),
//       password: _loginPassCtrl.text,
//     );
    
//     if (result['token'] != null) {
//       final user = result['user'] ?? result;
//       setState(() {
//         _currentUser = {
//           "name": user['fullName'] ?? user['name'] ?? _loginEmailCtrl.text.split('@')[0],
//           "email": user['email'] ?? _loginEmailCtrl.text.trim(),
//         };
//         _authLoading = false;
//       });
//     } else {
//       setState(() {
//         _authError = result['message'] ?? 'Login failed. Check credentials.';
//         _authLoading = false;
//       });
//     }
//   } catch (e) {
//     setState(() {
//       _authError = e.toString().replaceAll('Exception: ', '');
//       _authLoading = false;
//     });
//   }
// }

// Future<void> _handleRegister() async {
//   setState(() {
//     _authError = "";
//     _authLoading = true;
//   });
//   if (_regNameCtrl.text.isEmpty ||
//       _regEmailCtrl.text.isEmpty ||
//       _regPassCtrl.text.isEmpty ||
//       _regConfirmCtrl.text.isEmpty) {
//     setState(() {
//       _authError = "Please fill in all required fields.";
//       _authLoading = false;
//     });
//     return;
//   }
//   if (_regPassCtrl.text != _regConfirmCtrl.text) {
//     setState(() {
//       _authError = "Passwords do not match.";
//       _authLoading = false;
//     });
//     return;
//   }
//   if (_regPassCtrl.text.length < 6) {
//     setState(() {
//       _authError = "Password must be at least 6 characters.";
//       _authLoading = false;
//     });
//     return;
//   }

//   try {
//     // ✅ Real API call — saves token automatically
//     final result = await ApiService.registerUserWithDetails(
//       fullName: _regNameCtrl.text.trim(),
//       email: _regEmailCtrl.text.trim(),
//       phone: _regPhoneCtrl.text.trim(),
//       password: _regPassCtrl.text,
//       confirmPassword: _regConfirmCtrl.text,
//     );

//     if (result['token'] != null) {
//       final user = result['user'] ?? result;
//       setState(() {
//         _currentUser = {
//           "name": user['fullName'] ?? user['name'] ?? _regNameCtrl.text,
//           "email": user['email'] ?? _regEmailCtrl.text.trim(),
//         };
//         _authLoading = false;
//       });
//     } else {
//       setState(() {
//         _authError = result['message'] ?? 'Registration failed.';
//         _authLoading = false;
//       });
//     }
//   } catch (e) {
//     setState(() {
//       _authError = e.toString().replaceAll('Exception: ', '');
//       _authLoading = false;
//     });
//   }
// }
//   void _handleLogout() {
//     setState(() {
//       _currentUser = null;
//       _selectedMethod = null;
//       _screenshot = null;
//       _screenshotPath = null;
//       _agreed = false;
//       _loginEmailCtrl.clear();
//       _loginPassCtrl.clear();
//       _regNameCtrl.clear();
//       _regEmailCtrl.clear();
//       _regPhoneCtrl.clear();
//       _regPassCtrl.clear();
//       _regConfirmCtrl.clear();
//     });
//   }

//   void _handleCopy(String value, String key) {
//     Clipboard.setData(ClipboardData(text: value));
//     setState(() => _copiedKey = key);
//     Future.delayed(const Duration(seconds: 2), () {
//       if (mounted) setState(() => _copiedKey = null);
//     });
//   }

//   Future<void> _pickScreenshot() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _screenshot = File(picked.path);
//         _screenshotPath = picked.path;
//       });
//     }
//   }

//   String _buildWAMessage() {
//     final courses = widget.cartItems.map((c) => "• ${c.title}").join("\n");
//     return Uri.encodeComponent(
//       "Hi ITechSkill! 👋\n\nI have made payment for:\n$courses\n\nPayment Method: ${_selectedMethod ?? '—'}\nTotal: \$${widget.cartTotal.toStringAsFixed(2)}\nName: ${_currentUser?['name'] ?? '—'}\n\nPlease find my payment screenshot attached.",
//     );
//   }

//   Future<void> _handleSubmit() async {
//     setState(() => _error = "");

//     if (_selectedMethod == null) {
//       setState(() => _error = "Please select a payment method.");
//       return;
//     }

   
//      if (!_agreed) {
//     setState(() => _error = "Please confirm and agree to the terms.");
//     return;
//   }

// if (_proofMode == "upload" && _screenshot == null) {
//     setState(() => _error = "Please upload your payment screenshot.");
//     return;
//   }

//   setState(() => _submitting = true);

//     if (_proofMode == "whatsapp") {
//       if (!_agreed) {
//         setState(() => _error = "Please confirm and agree to the terms.");
//         return;
//       }

//       setState(() => _submitting = true);

//       try {
//         // Prepare order data
//         final orderData = {
//           'items': widget.cartItems
//               .map(
//                 (item) => ({
//                   'courseId': item.id,
//                   'title': item.title,
//                   'price': item.price,
//                   'thumbnail': item.thumbnail ?? '',
//                   'instructor': item.instructor ?? '',
//                 }),
//               )
//               .toList(),
//           'subtotal': widget.cartTotal,
//           'tax': widget.cartTotal * 0.18,
//           'total': widget.cartTotal * 1.18,
//           'paymentMethod': _selectedMethod,
//           'proofMode': _proofMode,
//           'transactionId': _txIdCtrl.text,
//            'status': 'pending',
//         };
//         debugPrint('📦 Submitting order: ${orderData.toString()}');

//         // Submit order to backend using ApiService
//         final result = await ApiService.submitOrder(
//           orderData: orderData,
//           screenshot: _proofMode == "upload" ? _screenshot : null,
//         );
//      debugPrint('✅ Order result: $result');
//         setState(() => _submitting = false);

// final bool isSuccess =
//         result['success'] == true || result['orderId'] != null;
//      if (!isSuccess) {
//       setState(() => _error = result['message'] ?? 'Failed to submit order.');
//       return;
//     }
 
//           if (_proofMode == "whatsapp") {
//           final waUrl =
//               "https://wa.me/$_whatsappNumber?text=${_buildWAMessage()}";
//           if (await canLaunchUrl(Uri.parse(waUrl))) {
//             await launchUrl(
//               Uri.parse(waUrl),
//               mode: LaunchMode.externalApplication,
//             );
//           }
//           }
//           widget.clearCart();
//           setState(() => _success = true);
//            } catch (e) {
        
//           setState(
//             () => _error = result['message'] ?? 'Failed to submit order',
//           );
//         }
//       } catch (e) {
//     setState(() {
//       _submitting = false;
//       _error = e.toString().replaceAll('Exception: ', '');
//     });
//   }
// }
// }
//     // Upload mode with screenshot
//     if (_screenshot == null) {
//       setState(() => _error = "Please upload your payment screenshot.");
//       return;
//     }
//     if (!_agreed) {
//       setState(() => _error = "Please confirm and agree to the terms.");
//       return;
//     }

//     setState(() => _submitting = true);

//     try {
//       final orderData = {
//         'items': widget.cartItems
//             .map(
//               (item) => ({
//                 'courseId': item.id,
//                 'title': item.title,
//                 'price': item.price,
//                 'thumbnail': item.thumbnail ?? '',
//                 'instructor': item.instructor ?? '',
//               }),
//             )
//             .toList(),
//         'subtotal': widget.cartTotal,
//         'tax': widget.cartTotal * 0.18,
//         'total': widget.cartTotal * 1.18,
//         'paymentMethod': _selectedMethod,
//         'proofMode': _proofMode,
//         'transactionId': _txIdCtrl.text,
//       };

//       final result = await ApiService.submitOrder(
//         orderData: orderData,
//         screenshot: _screenshot,
//       );

//       setState(() => _submitting = false);

//       if (result['success'] == true || result['orderId'] != null) {
//         widget.clearCart();
//         setState(() => _success = true);
//       } else {
//         setState(() => _error = result['message'] ?? 'Failed to submit order');
//       }
//     } catch (e) {
//       setState(() => _submitting = false);
//       setState(() => _error = "Error: $e");
//     }
//   }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:itechskill_app/services/api_service.dart';

// ==================== MODELS ====================
class PaymentMethod {
  final String id;
  final String label;
  final Color accentColor;
  final Color bgLight;
  final List<PaymentDetail> details;
  final Widget Function() logoBuilder;

  PaymentMethod({
    required this.id,
    required this.label,
    required this.accentColor,
    required this.bgLight,
    required this.details,
    required this.logoBuilder,
  });
}

class PaymentDetail {
  final String label;
  final String value;
  PaymentDetail({required this.label, required this.value});
}

class CourseItem {
  final String id;
  final String title;
  final String price;
  final String? thumbnail;
  final String? instructor;

  CourseItem({
    required this.id,
    required this.title,
    required this.price,
    this.thumbnail,
    this.instructor,
  });
}

// ==================== LOGO WIDGETS ====================
class JazzCashLogo extends StatelessWidget {
  const JazzCashLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFFCC0000),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Stack(
        children: [
          const Center(
            child: Text(
              'JAZZ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 6,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Positioned(
            bottom: 3,
            left: 0,
            right: 0,
            child: const Center(
              child: Text(
                'Cash',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 8,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EasypaisaLogo extends StatelessWidget {
  const EasypaisaLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFF00A550),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 6,
            top: 6,
            child: Container(
              width: 14,
              height: 14,
              decoration: const BoxDecoration(
                color: Color(0xFFFFD700),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  'e',
                  style: TextStyle(
                    color: Color(0xFF00A550),
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 5,
            top: 3,
            child: const Text(
              'easy',
              style: TextStyle(
                color: Colors.white,
                fontSize: 5.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Positioned(
            right: 5,
            bottom: 3,
            child: const Text(
              'paisa',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 6.5,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HBLLogo extends StatelessWidget {
  const HBLLogo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFF003087),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Stack(
        children: [
          const Center(
            child: Text(
              'HBL',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ),
          Positioned(
            bottom: 3,
            left: 0,
            right: 0,
            child: const Center(
              child: Text(
                'BANK',
                style: TextStyle(
                  color: Color(0xFFC8A84B),
                  fontSize: 5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== STYLED INPUT FIELD ====================
class _InputField extends StatelessWidget {
  final IconData icon;
  final String placeholder;
  final TextEditingController controller;
  final Widget? suffixWidget;
  final bool obscureText;
  final TextInputType? keyboardType;

  const _InputField({
    Key? key,
    required this.icon,
    required this.placeholder,
    required this.controller,
    this.suffixWidget,
    this.obscureText = false,
    this.keyboardType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1.5),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Icon(icon, size: 16, color: const Color(0xFFAA94CC)),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              keyboardType: keyboardType,
              decoration: InputDecoration(
                hintText: placeholder,
                hintStyle: const TextStyle(
                  color: Color(0xFFBDB5CC),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 13,
                ),
              ),
              style: const TextStyle(fontSize: 14, color: Color(0xFF1A1228)),
            ),
          ),
          if (suffixWidget != null)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: suffixWidget!,
            ),
        ],
      ),
    );
  }
}

// ==================== STEP BADGE ====================
class _StepBadge extends StatelessWidget {
  final String number;
  final bool active;
  final bool done;

  const _StepBadge({
    Key? key,
    required this.number,
    required this.active,
    required this.done,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: done
            ? null
            : (active
                  ? const LinearGradient(
                      colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null),
        color: done
            ? const Color(0xFF059669)
            : (active ? null : const Color(0xFFEDE9F8)),
        boxShadow: active || done
            ? [
                BoxShadow(
                  color:
                      (done ? const Color(0xFF059669) : const Color(0xFF7C3AED))
                          .withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: done
            ? const Icon(Icons.check, color: Colors.white, size: 16)
            : Text(
                number,
                style: TextStyle(
                  color: active ? Colors.white : const Color(0xFFAA94CC),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
      ),
    );
  }
}

// ==================== GRADIENT BUTTON ====================
class _GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final List<Color> colors;
  final IconData? leadingIcon;

  const _GradientButton({
    Key? key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.colors = const [Color(0xFF6B21A8), Color(0xFF9333EA)],
    this.leadingIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (onPressed == null || isLoading) ? null : onPressed,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          gradient: (onPressed == null || isLoading)
              ? null
              : LinearGradient(
                  colors: colors,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
          color: (onPressed == null || isLoading)
              ? const Color(0xFFD1C4E9)
              : null,
          borderRadius: BorderRadius.circular(10),
          boxShadow: (onPressed != null && !isLoading)
              ? [
                  BoxShadow(
                    color: colors.first.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: 16, color: Colors.white),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// ==================== MAIN CHECKOUT PAGE ====================
class CheckoutPage extends StatefulWidget {
  final List<CourseItem> cartItems;
  final double cartTotal;
  final double cartOriginalTotal;
  final VoidCallback clearCart;

  const CheckoutPage({
    Key? key,
    required this.cartItems,
    required this.cartTotal,
    required this.cartOriginalTotal,
    required this.clearCart,
  }) : super(key: key);

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // Controllers
  final _loginEmailCtrl = TextEditingController();
  final _loginPassCtrl = TextEditingController();
  final _regNameCtrl = TextEditingController();
  final _regEmailCtrl = TextEditingController();
  final _regPhoneCtrl = TextEditingController();
  final _regPassCtrl = TextEditingController();
  final _regConfirmCtrl = TextEditingController();
  final _txIdCtrl = TextEditingController();

  // Auth state
  Map<String, dynamic>? _currentUser;
  String _authTab = "login";
  bool _authLoading = false;
  String _authError = "";
  bool _showPass = false;
  bool _showPass2 = false;

  // Checkout state
  String? _selectedMethod;
  File? _screenshot;
  String? _screenshotPath;
  bool _agreed = false;
  bool _submitting = false;
  bool _success = false;
  String _error = "";
  String? _copiedKey;
  bool _summaryOpen = true;
  String _proofMode = "upload";

  final String _whatsappNumber = "923485896082";

  final List<PaymentMethod> _paymentMethods = [
    PaymentMethod(
      id: "JazzCash",
      label: "JazzCash",
      accentColor: const Color(0xFFCC0000),
      bgLight: const Color(0xFFFFF5F5),
      details: [
        PaymentDetail(label: "Account Number", value: "03309998880"),
        PaymentDetail(label: "Account Name", value: "ITechSkill"),
      ],
      logoBuilder: () => const JazzCashLogo(),
    ),
    PaymentMethod(
      id: "Easypaisa",
      label: "Easypaisa",
      accentColor: const Color(0xFF00A550),
      bgLight: const Color(0xFFF0FDF4),
      details: [
        PaymentDetail(label: "Account Number", value: "03309998880"),
        PaymentDetail(label: "Account Name", value: "ITechSkill"),
      ],
      logoBuilder: () => const EasypaisaLogo(),
    ),
    PaymentMethod(
      id: "BankTransfer",
      label: "Bank Transfer",
      accentColor: const Color(0xFF003087),
      bgLight: const Color(0xFFEFF6FF),
      details: [
        PaymentDetail(label: "Bank Name", value: "HBL"),
        PaymentDetail(label: "Account No", value: "1234-5678-9012"),
        PaymentDetail(label: "IBAN", value: "PK36HABB0000001123456702"),
        PaymentDetail(label: "Branch Code", value: "0429"),
        PaymentDetail(label: "Account Name", value: "ITechSkill Pvt Ltd"),
      ],
      logoBuilder: () => const HBLLogo(),
    ),
  ];

  bool get isLoggedIn => _currentUser != null;
  bool get stepTwoActive => isLoggedIn;
  bool get stepThreeActive => isLoggedIn && _selectedMethod != null;
  bool get stepFourActive =>
      isLoggedIn &&
      _selectedMethod != null &&
      (_proofMode == "whatsapp" || _screenshot != null);

  double get progressPct {
    if (!isLoggedIn) return 10;
    if (_selectedMethod == null) return 30;
    if (_screenshot == null && _proofMode == "upload") return 60;
    if (!_agreed) return 80;
    return 100;
  }

  int get discountPercent {
    if (widget.cartOriginalTotal > 0) {
      return ((1 - widget.cartTotal / widget.cartOriginalTotal) * 100).round();
    }
    return 0;
  }

  PaymentMethod? get activeMethod {
    if (_selectedMethod == null) return null;
    return _paymentMethods.firstWhere(
      (m) => m.id == _selectedMethod,
      orElse: () => _paymentMethods[0],
    );
  }

  @override
  void dispose() {
    _loginEmailCtrl.dispose();
    _loginPassCtrl.dispose();
    _regNameCtrl.dispose();
    _regEmailCtrl.dispose();
    _regPhoneCtrl.dispose();
    _regPassCtrl.dispose();
    _regConfirmCtrl.dispose();
    _txIdCtrl.dispose();
    super.dispose();
  }

  // ==================== BUILD ====================
  @override
  Widget build(BuildContext context) {
    if (_success) return _buildSuccessScreen();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FA),
      body: Column(
        children: [
          _buildHeader(),
          _buildProgressBar(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Column(
                children: [
                  _buildStep1Account(),
                  const SizedBox(height: 12),
                  _buildStep2PaymentMethod(),
                  const SizedBox(height: 12),
                  if (activeMethod != null) ...[
                    _buildPaymentDetails(),
                    const SizedBox(height: 12),
                  ],
                  _buildStep3SendProof(),
                  const SizedBox(height: 12),
                  _buildStep4Confirm(),
                  const SizedBox(height: 12),
                  _buildOrderSummary(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HEADER ──
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEDE9F8))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4A1272), Color(0xFF9333EA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    'i',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'ITechSkill',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2D1B4E),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Checkout',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF7C3AED),
              ),
            ),
          ),
          const Spacer(),
          if (isLoggedIn)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E8FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE9D5FF)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        (_currentUser?['name'] ?? 'U')[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _currentUser?['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                ],
              ),
            ),
          OutlinedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 12,
              color: Color(0xFF7C3AED),
            ),
            label: const Text(
              'Back',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF7C3AED),
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFDDD6FE)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
          ),
        ],
      ),
    );
  }

  // ── PROGRESS BAR ──
  Widget _buildProgressBar() {
    return Container(
      height: 3,
      color: const Color(0xFFEDE9F8),
      child: FractionallySizedBox(
        widthFactor: progressPct / 100,
        alignment: Alignment.centerLeft,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
            ),
          ),
        ),
      ),
    );
  }

  // ── STEP CARD SHELL ──
  Widget _buildStepCard({
    required String number,
    required bool active,
    required bool done,
    required String title,
    required String subtitle,
    required Widget body,
    double opacity = 1.0,
  }) {
    return Opacity(
      opacity: opacity,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? const Color(0xFFDDD6FE) : const Color(0xFFF0EBF9),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
              child: Row(
                children: [
                  _StepBadge(number: number, active: active, done: done),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1228),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFFAA94CC),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 1, color: const Color(0xFFF5F0FC)),
            Padding(padding: const EdgeInsets.all(16), child: body),
          ],
        ),
      ),
    );
  }

  // ── STEP 1: ACCOUNT ──
  Widget _buildStep1Account() {
    return _buildStepCard(
      number: "1",
      active: !isLoggedIn,
      done: isLoggedIn,
      title: isLoggedIn
          ? "Signed in as ${_currentUser?['name'] ?? _currentUser?['email']}"
          : "Sign In or Create Account",
      subtitle: isLoggedIn
          ? "You're all set — proceed to payment below"
          : "Required to complete your order",
      body: isLoggedIn ? _buildLoggedInBox() : _buildAuthForms(),
    );
  }

  Widget _buildLoggedInBox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6B21A8), Color(0xFF9333EA)],
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                (_currentUser?['name'] ?? 'U')[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _currentUser?['name'] ?? '',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF166534),
                  ),
                ),
                Text(
                  _currentUser?['email'] ?? '',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF15803D),
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _handleLogout,
            style: TextButton.styleFrom(
              side: const BorderSide(color: Color(0xFF86EFAC)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
            child: const Text(
              'Sign out',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF166534),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthForms() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF5F3FA),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFEDE9F8)),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              Expanded(child: _buildAuthTabBtn("login", "Sign In")),
              Expanded(child: _buildAuthTabBtn("register", "Create Account")),
            ],
          ),
        ),
        const SizedBox(height: 14),
        if (_authTab == "login") _buildLoginForm(),
        if (_authTab == "register") _buildRegisterForm(),
      ],
    );
  }

  Widget _buildAuthTabBtn(String tab, String label) {
    final isActive = _authTab == tab;
    return GestureDetector(
      onTap: () => setState(() {
        _authTab = tab;
        _authError = "";
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isActive
                  ? const Color(0xFF6B21A8)
                  : const Color(0xFF9CA3AF),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        _InputField(
          icon: Icons.email_outlined,
          placeholder: "Email address",
          controller: _loginEmailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.lock_outline,
          placeholder: "Password",
          controller: _loginPassCtrl,
          obscureText: !_showPass,
          suffixWidget: GestureDetector(
            onTap: () => setState(() => _showPass = !_showPass),
            child: Icon(
              _showPass
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 16,
              color: const Color(0xFFAA94CC),
            ),
          ),
        ),
        if (_authError.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildErrorBox(_authError),
        ],
        const SizedBox(height: 12),
        _GradientButton(
          label: "Sign In & Continue →",
          onPressed: _handleLogin,
          isLoading: _authLoading,
          colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
        ),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      children: [
        _InputField(
          icon: Icons.person_outline,
          placeholder: "Full name",
          controller: _regNameCtrl,
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.email_outlined,
          placeholder: "Email address",
          controller: _regEmailCtrl,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.phone_outlined,
          placeholder: "Phone number (optional)",
          controller: _regPhoneCtrl,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.lock_outline,
          placeholder: "Password",
          controller: _regPassCtrl,
          obscureText: !_showPass,
          suffixWidget: GestureDetector(
            onTap: () => setState(() => _showPass = !_showPass),
            child: Icon(
              _showPass
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 16,
              color: const Color(0xFFAA94CC),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.lock_outline,
          placeholder: "Confirm password",
          controller: _regConfirmCtrl,
          obscureText: !_showPass2,
          suffixWidget: GestureDetector(
            onTap: () => setState(() => _showPass2 = !_showPass2),
            child: Icon(
              _showPass2
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 16,
              color: const Color(0xFFAA94CC),
            ),
          ),
        ),
        if (_authError.isNotEmpty) ...[
          const SizedBox(height: 10),
          _buildErrorBox(_authError),
        ],
        const SizedBox(height: 12),
        _GradientButton(
          label: "Create Account & Continue →",
          onPressed: _handleRegister,
          isLoading: _authLoading,
          colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
        ),
      ],
    );
  }

  // ── STEP 2: PAYMENT METHOD ──
  Widget _buildStep2PaymentMethod() {
    return _buildStepCard(
      number: "2",
      active: stepTwoActive && _selectedMethod == null,
      done: _selectedMethod != null,
      title: "Choose Payment Method",
      subtitle: stepTwoActive
          ? "Select how you'd like to pay"
          : "Sign in first to continue",
      opacity: stepTwoActive ? 1.0 : 0.45,
      body: Row(
        children: _paymentMethods.map((method) {
          final isSelected = _selectedMethod == method.id;
          return Expanded(
            child: GestureDetector(
              onTap: stepTwoActive
                  ? () => setState(() {
                        _selectedMethod = method.id;
                        _error = "";
                      })
                  : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isSelected
                        ? method.accentColor
                        : const Color(0xFFE5E7EB),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  color: isSelected ? method.bgLight : Colors.white,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: method.accentColor.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  children: [
                    method.logoBuilder(),
                    const SizedBox(height: 6),
                    Text(
                      method.label,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? method.accentColor
                            : const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── PAYMENT DETAILS ──
  Widget _buildPaymentDetails() {
    final method = activeMethod!;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: method.accentColor.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: method.accentColor.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                _StepBadge(number: "2", active: false, done: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            const TextSpan(
                              text: "Send ",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1228),
                              ),
                            ),
                            TextSpan(
                              text: "\$${widget.cartTotal.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: method.accentColor,
                              ),
                            ),
                            TextSpan(
                              text: " via ${method.label}",
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1A1228),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Text(
                        "Copy the details",
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFFAA94CC),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: const Color(0xFFF5F0FC)),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: method.accentColor.withOpacity(0.2),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: method.details.asMap().entries.map((e) {
                      final i = e.key;
                      final d = e.value;
                      final copyKey = "${method.id}-$i";
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          border: i < method.details.length - 1
                              ? const Border(
                                  bottom: BorderSide(color: Color(0xFFF3F4F6)),
                                )
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              d.label,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  d.value,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A1228),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () => _handleCopy(d.value, copyKey),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _copiedKey == copyKey
                                          ? const Color(0xFFD1FAE5)
                                          : const Color(0xFFF3F4F6),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          _copiedKey == copyKey
                                              ? Icons.check
                                              : Icons.copy,
                                          size: 10,
                                          color: _copiedKey == copyKey
                                              ? const Color(0xFF059669)
                                              : const Color(0xFF6B7280),
                                        ),
                                        const SizedBox(width: 3),
                                        Text(
                                          _copiedKey == copyKey
                                              ? "Copied"
                                              : "Copy",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: _copiedKey == copyKey
                                                ? const Color(0xFF059669)
                                                : const Color(0xFF6B7280),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: method.accentColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("💳 ", style: TextStyle(fontSize: 12)),
                      const Text(
                        "Send exactly: ",
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                      Text(
                        "\$${widget.cartTotal.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    border: Border.all(color: const Color(0xFFFCD34D)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "⚠️ Send exact amount. Include name/phone in transfer note.",
                    style: TextStyle(fontSize: 10, color: Color(0xFFB45309)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── STEP 3: SEND PROOF ──
  Widget _buildStep3SendProof() {
    return _buildStepCard(
      number: "3",
      active: stepThreeActive,
      done: stepFourActive,
      title: "Send Payment Proof",
      subtitle: !stepTwoActive
          ? "Sign in first"
          : !stepThreeActive
              ? "Select a payment method first"
              : "Choose how to send your screenshot",
      opacity: stepThreeActive ? 1.0 : 0.45,
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildProofTab(
                  "upload",
                  "Upload",
                  Icons.cloud_upload_outlined,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildProofTab(
                  "whatsapp",
                  "WhatsApp",
                  Icons.chat_bubble_outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_proofMode == "upload") _buildUploadSection(),
          if (_proofMode == "whatsapp") _buildWhatsAppSection(),
        ],
      ),
    );
  }

  Widget _buildProofTab(String mode, String label, IconData icon) {
    final isActive = _proofMode == mode;
    final isWA = mode == "whatsapp";
    return GestureDetector(
      onTap: stepThreeActive
          ? () => setState(() {
                _proofMode = mode;
                if (mode == "whatsapp") {
                  _screenshot = null;
                  _screenshotPath = null;
                }
                _error = "";
              })
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          border: Border.all(
            color: isActive
                ? (isWA ? const Color(0xFF25D366) : const Color(0xFF7C3AED))
                : const Color(0xFFE5E7EB),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
          color: isActive
              ? (isWA ? const Color(0xFFF0FDF4) : const Color(0xFFF5F0FF))
              : Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 14,
              color: isActive
                  ? (isWA ? const Color(0xFF16A34A) : const Color(0xFF7C3AED))
                  : const Color(0xFF9CA3AF),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: isActive
                    ? (isWA ? const Color(0xFF16A34A) : const Color(0xFF7C3AED))
                    : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadSection() {
    return Column(
      children: [
        GestureDetector(
          onTap: _pickScreenshot,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(
                color: _screenshotPath != null
                    ? const Color(0xFF059669)
                    : const Color(0xFFDDD6FE),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: _screenshotPath != null
                ? Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.file(
                          File(_screenshotPath!),
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.cloud_upload,
                                  color: Colors.white,
                                  size: 22,
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Change",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                      horizontal: 16,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F0FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.cloud_upload_outlined,
                            size: 22,
                            color: Color(0xFF9333EA),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Upload screenshot",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4B3F6B),
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          "JPG, PNG — max 5 MB",
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFFAA94CC),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 10),
        _InputField(
          icon: Icons.tag,
          placeholder: "Transaction ID (optional)",
          controller: _txIdCtrl,
        ),
      ],
    );
  }

  Widget _buildWhatsAppSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFFDCFCE7),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.chat_bubble_outline,
              size: 26,
              color: Color(0xFF25D366),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "WhatsApp will open",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF166534),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Attach your payment screenshot and send",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Color(0xFF15803D)),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFBBF7D0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "📱 03309998880",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF14532D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── STEP 4: CONFIRM ──
  Widget _buildStep4Confirm() {
    return _buildStepCard(
      number: "4",
      active: stepFourActive,
      done: false,
      title: "Confirm & Submit",
      subtitle: "Review and place your order",
      opacity: stepFourActive ? 1.0 : 0.45,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _agreed
                  ? const Color(0xFFF5F0FF)
                  : const Color(0xFFFAFAFA),
              border: Border.all(
                color: _agreed
                    ? const Color(0xFFDDD6FE)
                    : const Color(0xFFE5E7EB),
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Checkbox(
                    value: _agreed,
                    onChanged: stepFourActive
                        ? (v) => setState(() {
                              _agreed = v ?? false;
                              _error = "";
                            })
                        : null,
                    activeColor: const Color(0xFF7C3AED),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _proofMode == "upload"
                        ? "I confirm I have sent the exact amount. I agree to Terms of Use."
                        : "I confirm I have sent the exact amount and will send screenshot on WhatsApp.",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF4B3F6B),
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_error.isNotEmpty) ...[
            const SizedBox(height: 8),
            _buildErrorBox(_error),
          ],
          const SizedBox(height: 12),
          _GradientButton(
            label: _proofMode == "whatsapp"
                ? "Send via WhatsApp"
                : "Submit Order →",
            onPressed: (!_agreed || _submitting) ? null : _handleSubmit,
            isLoading: _submitting,
            colors: _proofMode == "whatsapp"
                ? const [Color(0xFF16A34A), Color(0xFF22C55E)]
                : const [Color(0xFF6B21A8), Color(0xFF9333EA)],
            leadingIcon: _proofMode == "whatsapp"
                ? Icons.chat_bubble_outline
                : null,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.shield_outlined, size: 11, color: Color(0xFFAA94CC)),
              SizedBox(width: 4),
              Text(
                "Admin-verified",
                style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
              ),
              SizedBox(width: 12),
              Icon(Icons.access_time, size: 11, color: Color(0xFFAA94CC)),
              SizedBox(width: 4),
              Text(
                "Access in hours",
                style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── ORDER SUMMARY ──
  Widget _buildOrderSummary() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF0EBF9)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _summaryOpen = !_summaryOpen),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 14,
                      color: Color(0xFF7C3AED),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Order Summary",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1228),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${widget.cartItems.length}",
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _summaryOpen ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: const Color(0xFFAA94CC),
                  ),
                ],
              ),
            ),
          ),
          if (_summaryOpen) ...[
            Container(height: 1, color: const Color(0xFFF5F0FC)),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
              child: Column(
                children: widget.cartItems.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 34,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF22013A), Color(0xFF5C3600)],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: item.thumbnail != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.network(
                                    item.thumbnail!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Center(
                                      child: Text(
                                        "📚",
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ),
                                )
                              : const Center(
                                  child: Text(
                                    "📚",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A1228),
                                ),
                              ),
                              if (item.instructor != null)
                                Text(
                                  item.instructor!,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFFAA94CC),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          "\$${item.price}",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1228),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            Container(
              height: 1,
              color: const Color(0xFFF5F0FC),
              margin: const EdgeInsets.only(top: 4),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Original",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      Text(
                        "\$${widget.cartOriginalTotal.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  if (discountPercent > 0) ...[
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Discount",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        Text(
                          "−$discountPercent% off",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF059669),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF5F0FF), Color(0xFFFAF8FF)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1228),
                    ),
                  ),
                  Text(
                    "\$${widget.cartTotal.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF6B21A8),
                    ),
                  ),
                ],
              ),
            ),
          ],
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFFAFAFA),
              border: Border(top: BorderSide(color: Color(0xFFF0EBF9))),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(14),
                bottomRight: Radius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.shield_outlined, size: 11, color: Color(0xFFAA94CC)),
                SizedBox(width: 4),
                Text(
                  "Manually verified by ITechSkill",
                  style: TextStyle(fontSize: 10, color: Color(0xFFAA94CC)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── SUCCESS SCREEN ──
  Widget _buildSuccessScreen() {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(28),
            constraints: const BoxConstraints(maxWidth: 400),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF059669), Color(0xFF34D399)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF059669).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check, size: 35, color: Colors.white),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Order Submitted! 🎉",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1228),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _proofMode == "whatsapp"
                      ? "WhatsApp has opened. Attach your payment screenshot and send it."
                      : "Your payment proof has been received. You'll get confirmation within a few hours.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.access_time, size: 11, color: Color(0xFFAA94CC)),
                    SizedBox(width: 4),
                    Text(
                      "Reviewed in hours",
                      style: TextStyle(fontSize: 11, color: Color(0xFFAA94CC)),
                    ),
                    SizedBox(width: 16),
                    Icon(
                      Icons.shield_outlined,
                      size: 11,
                      color: Color(0xFFAA94CC),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "Verified by ITechSkill",
                      style: TextStyle(fontSize: 11, color: Color(0xFFAA94CC)),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                _GradientButton(
                  label: "Go to Dashboard →",
                  onPressed: () => Navigator.pop(context),
                  colors: const [Color(0xFF6B21A8), Color(0xFF9333EA)],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── ERROR BOX ──
  Widget _buildErrorBox(String message) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        border: Border.all(color: const Color(0xFFFECACA)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Text("⚠️ ", style: TextStyle(fontSize: 12)),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 12, color: Color(0xFFDC2626)),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== HANDLERS ====================

  Future<void> _handleLogin() async {
    setState(() {
      _authError = "";
      _authLoading = true;
    });
    if (_loginEmailCtrl.text.trim().isEmpty || _loginPassCtrl.text.isEmpty) {
      setState(() {
        _authError = "Please fill in all fields.";
        _authLoading = false;
      });
      return;
    }
    try {
      final result = await ApiService.loginUser(
        email: _loginEmailCtrl.text.trim(),
        password: _loginPassCtrl.text,
      );
      if (result['token'] != null) {
        final user = result['user'] ?? result;
        setState(() {
          _currentUser = {
            "name": user['fullName'] ??
                user['name'] ??
                _loginEmailCtrl.text.split('@')[0],
            "email": user['email'] ?? _loginEmailCtrl.text.trim(),
          };
          _authLoading = false;
        });
      } else {
        setState(() {
          _authError = result['message'] ?? 'Login failed. Check credentials.';
          _authLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _authError = e.toString().replaceAll('Exception: ', '');
        _authLoading = false;
      });
    }
  }

  Future<void> _handleRegister() async {
    setState(() {
      _authError = "";
      _authLoading = true;
    });
    if (_regNameCtrl.text.isEmpty ||
        _regEmailCtrl.text.isEmpty ||
        _regPassCtrl.text.isEmpty ||
        _regConfirmCtrl.text.isEmpty) {
      setState(() {
        _authError = "Please fill in all required fields.";
        _authLoading = false;
      });
      return;
    }
    if (_regPassCtrl.text != _regConfirmCtrl.text) {
      setState(() {
        _authError = "Passwords do not match.";
        _authLoading = false;
      });
      return;
    }
    if (_regPassCtrl.text.length < 6) {
      setState(() {
        _authError = "Password must be at least 6 characters.";
        _authLoading = false;
      });
      return;
    }
    try {
      final result = await ApiService.registerUserWithDetails(
        fullName: _regNameCtrl.text.trim(),
        email: _regEmailCtrl.text.trim(),
        phone: _regPhoneCtrl.text.trim(),
        password: _regPassCtrl.text,
        confirmPassword: _regConfirmCtrl.text,
      );
      if (result['token'] != null) {
        final user = result['user'] ?? result;
        setState(() {
          _currentUser = {
            "name": user['fullName'] ?? user['name'] ?? _regNameCtrl.text,
            "email": user['email'] ?? _regEmailCtrl.text.trim(),
          };
          _authLoading = false;
        });
      } else {
        setState(() {
          _authError = result['message'] ?? 'Registration failed.';
          _authLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _authError = e.toString().replaceAll('Exception: ', '');
        _authLoading = false;
      });
    }
  }

  void _handleLogout() {
    setState(() {
      _currentUser = null;
      _selectedMethod = null;
      _screenshot = null;
      _screenshotPath = null;
      _agreed = false;
      _loginEmailCtrl.clear();
      _loginPassCtrl.clear();
      _regNameCtrl.clear();
      _regEmailCtrl.clear();
      _regPhoneCtrl.clear();
      _regPassCtrl.clear();
      _regConfirmCtrl.clear();
    });
  }

  void _handleCopy(String value, String key) {
    Clipboard.setData(ClipboardData(text: value));
    setState(() => _copiedKey = key);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copiedKey = null);
    });
  }

  Future<void> _pickScreenshot() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _screenshot = File(picked.path);
        _screenshotPath = picked.path;
      });
    }
  }

  // ==================== MAIN SUBMIT METHOD (FIXED - NO DOUBLE CONVERSION) ====================
  Future<void> _handleSubmit() async {
    setState(() => _error = "");

    if (_selectedMethod == null) {
      setState(() => _error = "Please select a payment method.");
      return;
    }
    if (_proofMode == "upload" && _screenshot == null) {
      setState(() => _error = "Please upload your payment screenshot.");
      return;
    }
    if (!_agreed) {
      setState(() => _error = "Please confirm and agree to the terms.");
      return;
    }

    setState(() => _submitting = true);

    try {
      final String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch}';
      
      // Calculate tax and total (all in USD from cart)
      final double subtotalInUSD = widget.cartTotal;
      final double taxInUSD = subtotalInUSD * 0.18;
      final double totalInUSD = subtotalInUSD + taxInUSD;
      
      // Convert to PKR using the correct rate
      const double usdToPkrRate = 307.0;
      final double totalInPKR = totalInUSD * usdToPkrRate;

      if (totalInPKR <= 0) {
        setState(() {
          _submitting = false;
          _error = "Order total cannot be zero.";
        });
        return;
      }

      final orderData = {
        'orderId': orderId,
        'courses': widget.cartItems.map((item) {
          double priceInUSD = 0.0;
          if (item.price is String) {
            priceInUSD = double.tryParse(item.price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
          } else if (item.price is num) {
            priceInUSD = (item.price as num).toDouble();
          }
          // Send the price as is (without conversion) - let backend handle currency
          // The issue is double conversion, so send USD and let backend convert OR send PKR once
          return {
            'courseId': item.id,
            'title': item.title,
            'price': priceInUSD, // Send USD to avoid double conversion
            'thumbnail': item.thumbnail ?? '',
            'instructor': item.instructor ?? '',
          };
        }).toList(),
        'subtotal': subtotalInUSD,
        'tax': taxInUSD,
        'totalAmount': totalInUSD, // Send USD amount
        'totalAmountPKR': totalInPKR, // Send PKR amount as separate field
        'paymentMethod': _selectedMethod,
        'proofMode': _proofMode,
        'transactionId': _txIdCtrl.text.trim(),
        'status': 'pending',
        'paymentStatus': 'pending',
        'userName': _currentUser?['name'] ?? '',
        'userEmail': _currentUser?['email'] ?? '',
        'userPhone': _currentUser?['phone'] ?? '',
        'orderDate': DateTime.now().toIso8601String(),
        'itemsCount': widget.cartItems.length,
      };

      final result = await ApiService.submitOrder(
        orderData: orderData,
        screenshot: _proofMode == "upload" ? _screenshot : null,
      );

      setState(() => _submitting = false);

      if (result['success'] == true) {
        await _saveOrderLocally(orderData);
        if (_proofMode == "whatsapp") {
          final waUrl = "https://wa.me/$_whatsappNumber?text=${_buildWAMessage(orderId, totalInPKR)}";
          if (await canLaunchUrl(Uri.parse(waUrl))) {
            await launchUrl(Uri.parse(waUrl), mode: LaunchMode.externalApplication);
          }
        }
        widget.clearCart();
        setState(() => _success = true);
      } else {
        await _saveOrderLocally(orderData);
        setState(() => _error = result['message'] ?? 'Submission failed. Saved locally.');
      }
    } catch (e) {
      debugPrint('❌ Error: $e');
      setState(() {
        _submitting = false;
        _error = "Error: ${e.toString().replaceAll('Exception: ', '')}";
      });
    }
  }

  Future<void> _saveOrderLocally(Map<String, dynamic> orderData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> localOrders = prefs.getStringList('local_orders_history') ?? [];
      localOrders.add(jsonEncode({...orderData, 'localSavedAt': DateTime.now().toIso8601String()}));
      await prefs.setStringList('local_orders_history', localOrders);
      debugPrint('💾 Order saved locally.');
    } catch (e) {
      debugPrint('❌ Local save failed: $e');
    }
  }

  String _buildWAMessage(String orderId, double totalInPKR) {
    final courses = widget.cartItems.map((c) => "• ${c.title}").join("\n");
    return Uri.encodeComponent(
      "Hi ITechSkill! 👋\n\nOrder ID: $orderId\n\nI have made payment for:\n$courses\n\nPayment Method: ${_selectedMethod ?? '—'}\nTotal: Rs. ${totalInPKR.toStringAsFixed(0)}\nName: ${_currentUser?['name'] ?? '—'}\nEmail: ${_currentUser?['email'] ?? '—'}\n\nPlease find my payment screenshot attached.",
    );
  }
}