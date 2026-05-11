// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import 'package:video_player/video_player.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:itechskill_app/services/api_service.dart';

// class CourseVideoScreen extends StatefulWidget {
//   final String courseId;
//   final String courseTitle;
//   final String thumbnailUrl;

//   const CourseVideoScreen({
//     Key? key,
//     required this.courseId,
//     required this.courseTitle,
//     required this.thumbnailUrl,
//   }) : super(key: key);

//   @override
//   State<CourseVideoScreen> createState() => _CourseVideoScreenState();
// }

// class _CourseVideoScreenState extends State<CourseVideoScreen> {
//   VideoPlayerController? _controller;
//   bool _isLoading = true;
//   String? _error;
//   List<dynamic> _lectures = [];
//   int _currentIndex = 0;
//   String? _currentVideoUrl;
//   bool _showControls = true;

//   bool _isFullscreen = false;
//   bool _showingPdfMode = false;

//   static const Color _primary = Color(0xFF3D1A6E);
//   static const Color _primaryLight = Color(0xFF6A3BA5);
//   static const Color _accent = Color(0xFFB388FF);
//   static const Color _bg = Color(0xFF0D0D1A);
//   static const Color _surface = Color(0xFF1A1A2E);
//   static const Color _card = Color(0xFF16213E);

//   @override
//   void initState() {
//     super.initState();
//     _loadLectures();
//   }

//   @override
//   void dispose() {
//     _exitFullscreen();
//     _controller?.dispose();
//     super.dispose();
//   }

//   Future<void> _enterFullscreen() async {
//     await SystemChrome.setPreferredOrientations([
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.landscapeRight,
//     ]);
//     await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
//     if (mounted) setState(() => _isFullscreen = true);
//   }

//   Future<void> _exitFullscreen() async {
//     await SystemChrome.setPreferredOrientations([
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//     await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
//     if (mounted) setState(() => _isFullscreen = false);
//   }

//   void _toggleFullscreen() {
//     if (_isFullscreen) {
//       _exitFullscreen();
//     } else {
//       _enterFullscreen();
//     }
//   }

//   Future<void> _loadLectures() async {
//     try {
//       setState(() {
//         _isLoading = true;
//         _error = null;
//       });

//       final studentData = await ApiService.getUserData();
//       final studentId = studentData?['_id'] ?? '';

//       final response = await ApiService.get(
//         'lectures/course/${widget.courseId}?studentId=$studentId',
//       ).timeout(const Duration(seconds: 15));

//       List<dynamic> lectures = [];
//       if (response is Map) {
//         lectures = (response['lectures'] ?? response['data'] ?? []) as List;
//       } else if (response is List) {
//         lectures = response;
//       }

//       if (lectures.isEmpty) {
//         setState(() {
//           _error = 'No lectures found.';
//           _isLoading = false;
//         });
//         return;
//       }

//       setState(() => _lectures = lectures);
//       await _loadVideo(0);
//     } catch (e) {
//       setState(() {
//         _error = 'Failed to fetch lectures.\nError: $e';
//         _isLoading = false;
//       });
//     }
//   }

//   bool _lectureHasVideo(Map<String, dynamic> lecture) {
//     final id = lecture['_id']?.toString() ?? '';
//     return id.isNotEmpty;
//   }

//   Future<void> _loadVideo(int index) async {
//     if (index < 0 || index >= _lectures.length) return;

//     setState(() {
//       _isLoading = true;
//       _error = null;
//       _showingPdfMode = false;
//     });

//     final old = _controller;
//     setState(() => _controller = null);
//     await old?.dispose();

//     final lecture = _lectures[index] as Map<String, dynamic>;
//     final lectureId = lecture['_id']?.toString() ?? '';

//     final bool hasPdf = _lectureHasPdf(lecture);
//     final bool isAssignment = lecture['isAssignment'] == true ||
//         lecture['type'] == 'assignment' ||
//         (hasPdf &&
//             (lecture['videoPath'] == null ||
//                 lecture['videoPath'].toString().isEmpty));

//     if (isAssignment && hasPdf) {
//       setState(() {
//         _currentIndex = index;
//         _isLoading = false;
//         _showingPdfMode = true;
//       });
//       return;
//     }

//     debugPrint('🎬 Getting signed URL for lecture: $lectureId');

//     try {
//       final token = await ApiService.getToken();
//       final response = await ApiService.getWithHeaders(
//         'lectures/stream/video/$lectureId',
//         headers: {'Authorization': 'Bearer $token'},
//       );

//       final signedUrl = response is Map<String, dynamic>
//           ? response['url']?.toString() ?? ''
//           : '';

//       if (signedUrl.isEmpty) {
//         if (hasPdf) {
//           setState(() {
//             _currentIndex = index;
//             _isLoading = false;
//             _showingPdfMode = true;
//           });
//           return;
//         }
//         setState(() {
//           _error =
//               'No video found for this lecture.\nPlease upload a video from the admin panel.';
//           _isLoading = false;
//         });
//         return;
//       }

//       setState(() => _currentVideoUrl = signedUrl);
//       debugPrint('✅ Signed URL: $signedUrl');

//       final headers = <String, String>{
//         if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
//       };

//       final controller = VideoPlayerController.networkUrl(
//         Uri.parse(signedUrl),
//         httpHeaders: headers,
//       );

//       controller.addListener(() {
//         if (controller.value.hasError && mounted && _error == null) {
//           debugPrint('❌ Player error: ${controller.value.errorDescription}');
//           setState(() {
//             _error =
//                 'Failed to load video.\n${controller.value.errorDescription}';
//             _isLoading = false;
//           });
//         }
//       });

//       await controller.initialize().timeout(
//         const Duration(seconds: 30),
//         onTimeout: () {
//           controller.dispose();
//           throw Exception('Video timed out.');
//         },
//       );

//       if (!mounted) {
//         await controller.dispose();
//         return;
//       }

//       setState(() {
//         _controller = controller;
//         _currentIndex = index;
//         _isLoading = false;
//         _showingPdfMode = false;
//       });

//       await _controller!.play();
//     } catch (e) {
//       debugPrint('❌ Video load error: $e');
//       if (mounted) {
//         if (hasPdf) {
//           setState(() {
//             _currentIndex = index;
//             _isLoading = false;
//             _showingPdfMode = true;
//           });
//           return;
//         }
//         setState(() {
//           _error = 'Failed to load video.\n\n$e';
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   bool _lectureHasPdf(Map<String, dynamic> lecture) {
//     return (lecture['hasPdf'] == true) ||
//         (lecture['pdfPath'] != null &&
//             lecture['pdfPath'].toString().isNotEmpty) ||
//         (lecture['pdf'] != null && lecture['pdf'].toString().isNotEmpty);
//   }

//   Future<void> _openPDF(Map<String, dynamic> lecture) async {
//     final lectureId = lecture['_id']?.toString() ?? '';
//     if (lectureId.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//             content: Text('Invalid lecture ID'),
//             backgroundColor: Colors.red),
//       );
//       return;
//     }

//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => const Center(
//         child: CircularProgressIndicator(color: _accent),
//       ),
//     );

//     try {
//       final token = await ApiService.getToken();
//       final dio = Dio();
//       final response = await dio.get(
//         'https://itechskill.com/api/lectures/stream/pdf/$lectureId',
//         options: Options(headers: {'Authorization': 'Bearer $token'}),
//       );

//       if (mounted) Navigator.of(context).pop();

//       final data = response.data;
//       if (data['success'] == true && data['url'] != null) {
//         final pdfUrl = data['url'].toString();
//         final secureUrl = pdfUrl.replaceFirst(RegExp(r'^http:'), 'https:');
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => SecurePDFViewer(
//               pdfUrl: secureUrl,
//               title: lecture['title']?.toString() ?? 'Assignment PDF',
//             ),
//           ),
//         );
//       } else {
//         throw data['message'] ?? 'Failed to get PDF URL';
//       }
//     } catch (e) {
//       if (mounted) Navigator.of(context).pop();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text('Error opening PDF: $e'),
//             backgroundColor: Colors.red),
//       );
//     }
//   }

//   String forceHttps(String url) {
//     return url.replaceFirst(RegExp(r'^http:'), 'https:');
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isFullscreen) {
//       return Scaffold(
//         backgroundColor: Colors.black,
//         body: Stack(
//           children: [
//             Center(child: _buildVideoPlayerContent()),
//             Positioned(
//               top: 16,
//               right: 16,
//               child: SafeArea(
//                 child: GestureDetector(
//                   onTap: _exitFullscreen,
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.6),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Icon(
//                       Icons.fullscreen_exit_rounded,
//                       color: Colors.white,
//                       size: 24,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: _bg,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(),
//             _buildVideoSection(),
//             _buildPlaylistHeader(),
//             Expanded(child: _buildPlaylist()),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(colors: [_primary, _primaryLight]),
//       ),
//       child: Row(
//         children: [
//           IconButton(
//             icon: const Icon(Icons.arrow_back_ios,
//                 color: Colors.white, size: 20),
//             onPressed: () => Navigator.pop(context),
//           ),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   widget.courseTitle,
//                   style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 if (_lectures.isNotEmpty)
//                   Text(
//                     '${_lectures.length} Lectures',
//                     style: TextStyle(
//                         color: Colors.white.withOpacity(0.7), fontSize: 12),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVideoSection() {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final maxVideoHeight = screenHeight * 0.30;

//     return ConstrainedBox(
//       constraints: BoxConstraints(maxHeight: maxVideoHeight),
//       child: Container(
//         color: Colors.black,
//         child: _isLoading
//             ? _buildVideoLoader()
//             : _showingPdfMode
//                 ? _buildPdfVideoArea()
//                 : _error != null
//                     ? _buildErrorWidget()
//                     : (_controller != null &&
//                             _controller!.value.isInitialized)
//                         ? _buildVideoPlayer()
//                         : _buildVideoPlaceholder(),
//       ),
//     );
//   }

//   Widget _buildPdfVideoArea() {
//     final lecture = _lectures.isNotEmpty
//         ? _lectures[_currentIndex] as Map<String, dynamic>
//         : null;

//     return AspectRatio(
//       aspectRatio: 16 / 9,
//       child: GestureDetector(
//         onTap: lecture != null ? () => _openPDF(lecture) : null,
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 const Color(0xFF1A0A2E),
//                 const Color(0xFF2D0A0A),
//               ],
//             ),
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 width: 72,
//                 height: 72,
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.15),
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                       color: Colors.red.withOpacity(0.4), width: 2),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.red.withOpacity(0.3),
//                         blurRadius: 20,
//                         spreadRadius: 4),
//                   ],
//                 ),
//                 child: const Icon(
//                   Icons.picture_as_pdf_rounded,
//                   color: Colors.red,
//                   size: 38,
//                 ),
//               ),
//               const SizedBox(height: 14),
//               Text(
//                 lecture?['title']?.toString() ?? 'Assignment',
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                 ),
//                 textAlign: TextAlign.center,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 6),
//               Container(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(color: Colors.red.withOpacity(0.4)),
//                 ),
//                 child: const Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.touch_app_rounded,
//                         color: Colors.red, size: 14),
//                     SizedBox(width: 5),
//                     Text(
//                       'Tap to Open PDF',
//                       style: TextStyle(
//                           color: Colors.red,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── CHANGED: removed URL text display, only spinner + label ──
//   Widget _buildVideoLoader() {
//     return AspectRatio(
//       aspectRatio: 16 / 9,
//       child: Container(
//         color: _surface,
//         child: const Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CircularProgressIndicator(color: _accent),
//               SizedBox(height: 12),
//               Text(
//                 'Loading...',
//                 style: TextStyle(color: Colors.white54, fontSize: 13),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildErrorWidget() {
//     return AspectRatio(
//       aspectRatio: 16 / 9,
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         color: _surface,
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const SizedBox(height: 12),
//               const Icon(Icons.error_outline,
//                   color: Colors.redAccent, size: 36),
//               const SizedBox(height: 10),
//               Text(_error!,
//                   style:
//                       const TextStyle(color: Colors.white70, fontSize: 11),
//                   textAlign: TextAlign.center),
//               const SizedBox(height: 14),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   ElevatedButton.icon(
//                     onPressed: _loadLectures,
//                     icon: const Icon(Icons.refresh, size: 16),
//                     label: const Text('Retry'),
//                     style: ElevatedButton.styleFrom(
//                         backgroundColor: _primary,
//                         foregroundColor: Colors.white),
//                   ),
//                   if (_lectures.isNotEmpty &&
//                       _currentIndex < _lectures.length - 1) ...[
//                     const SizedBox(width: 10),
//                     OutlinedButton.icon(
//                       onPressed: () => _loadVideo(_currentIndex + 1),
//                       icon: const Icon(Icons.skip_next,
//                           size: 16, color: Colors.white70),
//                       label: const Text('Skip',
//                           style: TextStyle(color: Colors.white70)),
//                       style: OutlinedButton.styleFrom(
//                           side: const BorderSide(color: Colors.white24)),
//                     ),
//                   ],
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildVideoPlaceholder() {
//     return AspectRatio(
//       aspectRatio: 16 / 9,
//       child: Stack(fit: StackFit.expand, children: [
//         if (widget.thumbnailUrl.isNotEmpty)
//           Image.network(widget.thumbnailUrl,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) =>
//                   Container(color: _surface))
//         else
//           Container(color: _surface),
//         Container(
//           color: Colors.black.withOpacity(0.4),
//           child: Center(
//             child: Icon(Icons.play_circle_outline,
//                 color: Colors.white.withOpacity(0.8), size: 64),
//           ),
//         ),
//       ]),
//     );
//   }

//   Widget _buildVideoPlayerContent() {
//     if (_controller == null || !_controller!.value.isInitialized) {
//       return const SizedBox.shrink();
//     }
//     return AspectRatio(
//       aspectRatio: _controller!.value.aspectRatio,
//       child: VideoPlayer(_controller!),
//     );
//   }

//   Widget _buildVideoPlayer() {
//     return GestureDetector(
//       onTap: () => setState(() => _showControls = !_showControls),
//       child: Stack(
//         alignment: Alignment.bottomCenter,
//         children: [
//           _buildVideoPlayerContent(),
//           if (_showControls) _buildPlayerControls(),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlayerControls() {
//     return Container(
//       color: Colors.black54,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           VideoProgressIndicator(
//             _controller!,
//             allowScrubbing: true,
//             colors: const VideoProgressColors(
//                 playedColor: _accent,
//                 bufferedColor: Colors.white30,
//                 backgroundColor: Colors.white10),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 IconButton(
//                   icon: const Icon(Icons.skip_previous_rounded,
//                       color: Colors.white, size: 28),
//                   onPressed: _currentIndex > 0
//                       ? () => _loadVideo(_currentIndex - 1)
//                       : null,
//                 ),
//                 IconButton(
//                   icon: Icon(
//                       _controller!.value.isPlaying
//                           ? Icons.pause_rounded
//                           : Icons.play_arrow_rounded,
//                       color: Colors.white,
//                       size: 36),
//                   onPressed: () => setState(() {
//                     _controller!.value.isPlaying
//                         ? _controller!.pause()
//                         : _controller!.play();
//                   }),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.skip_next_rounded,
//                       color: Colors.white, size: 28),
//                   onPressed: _currentIndex < _lectures.length - 1
//                       ? () => _loadVideo(_currentIndex + 1)
//                       : null,
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.replay_rounded,
//                       color: Colors.white, size: 24),
//                   onPressed: () => _controller!.seekTo(Duration.zero),
//                 ),
//                 const Spacer(),
//                 IconButton(
//                   icon: Icon(
//                     _isFullscreen
//                         ? Icons.fullscreen_exit_rounded
//                         : Icons.fullscreen_rounded,
//                     color: Colors.white,
//                     size: 26,
//                   ),
//                   onPressed: _toggleFullscreen,
//                   tooltip:
//                       _isFullscreen ? 'Exit Fullscreen' : 'Fullscreen',
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlaylistHeader() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       color: _surface,
//       child: Row(
//         children: [
//           Container(
//               width: 4,
//               height: 18,
//               decoration: BoxDecoration(
//                   color: _accent,
//                   borderRadius: BorderRadius.circular(2))),
//           const SizedBox(width: 10),
//           const Text('Course Playlist',
//               style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 15,
//                   fontWeight: FontWeight.w700)),
//           const Spacer(),
//           if (_lectures.isNotEmpty)
//             Container(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//               decoration: BoxDecoration(
//                   color: _accent.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: _accent.withOpacity(0.3))),
//               child: Text('${_lectures.length} lectures',
//                   style: TextStyle(
//                       color: _accent,
//                       fontSize: 11,
//                       fontWeight: FontWeight.w600)),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPlaylist() {
//     if (_lectures.isEmpty && !_isLoading) {
//       return Center(
//           child: Text('No lectures available',
//               style:
//                   TextStyle(color: Colors.white.withOpacity(0.4))));
//     }

//     return Container(
//       color: _bg,
//       child: ListView.builder(
//         padding: const EdgeInsets.symmetric(vertical: 8),
//         itemCount: _lectures.length,
//         itemBuilder: (context, index) {
//           final lecture = _lectures[index] as Map<String, dynamic>;
//           final bool isSelected = index == _currentIndex;
//           final bool hasPdf = _lectureHasPdf(lecture);

//           final bool isAssignment = lecture['isAssignment'] == true ||
//               lecture['type'] == 'assignment' ||
//               (hasPdf &&
//                   (lecture['videoPath'] == null ||
//                       lecture['videoPath'].toString().isEmpty));

//           return GestureDetector(
//             onTap: () => _loadVideo(index),
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               margin:
//                   const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                 color: isSelected
//                     ? (isAssignment
//                         ? Colors.red.withOpacity(0.15)
//                         : _primary.withOpacity(0.25))
//                     : _card,
//                 borderRadius: BorderRadius.circular(14),
//                 border: Border.all(
//                     color: isSelected
//                         ? (isAssignment
//                             ? Colors.red.withOpacity(0.5)
//                             : _accent.withOpacity(0.5))
//                         : Colors.transparent,
//                     width: 1.5),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Row(
//                   children: [
//                     Container(
//                       width: 42,
//                       height: 42,
//                       decoration: BoxDecoration(
//                         gradient: isSelected
//                             ? (isAssignment
//                                 ? LinearGradient(colors: [
//                                     Colors.red.withOpacity(0.6),
//                                     Colors.red.withOpacity(0.3)
//                                   ])
//                                 : const LinearGradient(
//                                     colors: [_primary, _primaryLight]))
//                             : (isAssignment
//                                 ? LinearGradient(colors: [
//                                     Colors.red.withOpacity(0.1),
//                                     Colors.transparent
//                                   ])
//                                 : LinearGradient(colors: [
//                                     Colors.green.withOpacity(0.15),
//                                     Colors.transparent
//                                   ])),
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(
//                             color: isSelected
//                                 ? (isAssignment
//                                     ? Colors.red.withOpacity(0.5)
//                                     : _accent.withOpacity(0.4))
//                                 : (isAssignment
//                                     ? Colors.red.withOpacity(0.3)
//                                     : Colors.green.withOpacity(0.3))),
//                       ),
//                       child: Center(
//                         child: isSelected
//                             ? Icon(
//                                 isAssignment
//                                     ? Icons.picture_as_pdf_rounded
//                                     : Icons.play_arrow_rounded,
//                                 color: Colors.white,
//                                 size: 22,
//                               )
//                             : (isAssignment
//                                 ? Icon(Icons.picture_as_pdf_rounded,
//                                     color: Colors.red.shade300, size: 20)
//                                 : Text('${index + 1}',
//                                     style: TextStyle(
//                                         color: Colors.green.shade300,
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w700))),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             lecture['title'] ?? 'Lecture ${index + 1}',
//                             style: TextStyle(
//                                 color: isSelected
//                                     ? Colors.white
//                                     : Colors.white.withOpacity(0.85),
//                                 fontSize: 13,
//                                 fontWeight: isSelected
//                                     ? FontWeight.w700
//                                     : FontWeight.w500),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           const SizedBox(height: 4),
//                           Row(
//                             children: [
//                               Icon(
//                                   isAssignment
//                                       ? Icons.picture_as_pdf_rounded
//                                       : (isSelected
//                                           ? Icons.play_circle_rounded
//                                           : Icons.ondemand_video_rounded),
//                                   size: 12,
//                                   color: isAssignment
//                                       ? Colors.red
//                                       : (isSelected
//                                           ? _accent
//                                           : Colors.green.shade400)),
//                               const SizedBox(width: 4),
//                               Text(
//                                 isAssignment
//                                     ? (isSelected
//                                         ? 'Assignment (PDF)'
//                                         : 'Assignment')
//                                     : (isSelected
//                                         ? 'Now Playing'
//                                         : 'Tap to play'),
//                                 style: TextStyle(
//                                     fontSize: 11,
//                                     color: isAssignment
//                                         ? Colors.red
//                                         : (isSelected
//                                             ? _accent
//                                             : Colors.green.shade400)),
//                               ),
//                               if (!isAssignment && hasPdf) ...[
//                                 const SizedBox(width: 8),
//                                 const Icon(Icons.picture_as_pdf,
//                                     size: 12,
//                                     color: Colors.orangeAccent),
//                                 const SizedBox(width: 3),
//                                 const Text('PDF',
//                                     style: TextStyle(
//                                         fontSize: 10,
//                                         color: Colors.orangeAccent)),
//                               ],
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     if (!isAssignment && hasPdf)
//                       IconButton(
//                         icon: const Icon(Icons.picture_as_pdf,
//                             color: Colors.orangeAccent, size: 20),
//                         onPressed: () => _openPDF(lecture),
//                         tooltip: 'Open PDF',
//                       ),
//                     if (isAssignment && isSelected)
//                       const Icon(Icons.open_in_new_rounded,
//                           color: Colors.red, size: 18),
//                     if (!isAssignment && isSelected)
//                       const Icon(Icons.equalizer_rounded,
//                           color: _accent, size: 18),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // Secure PDF Viewer
// // ─────────────────────────────────────────────

// class SecurePDFViewer extends StatefulWidget {
//   final String pdfUrl;
//   final String title;

//   const SecurePDFViewer({
//     Key? key,
//     required this.pdfUrl,
//     this.title = 'Assignment PDF',
//   }) : super(key: key);

//   @override
//   State<SecurePDFViewer> createState() => _SecurePDFViewerState();
// }

// class _SecurePDFViewerState extends State<SecurePDFViewer> {
//   int _totalPages = 0;
//   int _currentPage = 0;
//   bool _isReady = false;
//   bool _isDownloading = true;
//   String? _localPath;
//   String? _downloadError;
//   PDFViewController? _pdfController;

//   @override
//   void initState() {
//     super.initState();
//     _downloadPdf();
//   }

//   Future<void> _downloadPdf() async {
//     try {
//       final dir = await getTemporaryDirectory();
//       final fileName =
//           widget.pdfUrl.split('/').last.split('?').first;
//       final localPath = '${dir.path}/$fileName';
//       final file = File(localPath);

//       if (!file.existsSync()) {
//         await Dio().download(widget.pdfUrl, localPath);
//       }

//       if (mounted) {
//         setState(() {
//           _localPath = localPath;
//           _isDownloading = false;
//         });
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() {
//           _downloadError = 'Failed to load PDF: $e';
//           _isDownloading = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0D0D1A),
//       appBar: AppBar(
//         title: Text(
//           widget.title,
//           style:
//               const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
//           overflow: TextOverflow.ellipsis,
//         ),
//         backgroundColor: const Color(0xFF3D1A6E),
//         foregroundColor: Colors.white,
//         actions: [
//           if (_isReady && _totalPages > 0)
//             Padding(
//               padding: const EdgeInsets.only(right: 16),
//               child: Center(
//                 child: Text(
//                   '${_currentPage + 1} / $_totalPages',
//                   style: const TextStyle(
//                       color: Colors.white70,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500),
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (_downloadError != null) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error_outline,
//                   color: Colors.red, size: 48),
//               const SizedBox(height: 12),
//               Text(
//                 _downloadError!,
//                 style: const TextStyle(
//                     color: Colors.white70, fontSize: 13),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   setState(() {
//                     _downloadError = null;
//                     _isDownloading = true;
//                   });
//                   _downloadPdf();
//                 },
//                 icon: const Icon(Icons.refresh),
//                 label: const Text('Retry'),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF3D1A6E),
//                   foregroundColor: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     if (_isDownloading || _localPath == null) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(color: Color(0xFFB388FF)),
//             SizedBox(height: 12),
//             Text('Downloading PDF...',
//                 style:
//                     TextStyle(color: Colors.white54, fontSize: 13)),
//           ],
//         ),
//       );
//     }

//     return Stack(
//       children: [
//         PDFView(
//           filePath: _localPath!,
//           enableSwipe: true,
//           swipeHorizontal: false,
//           autoSpacing: true,
//           pageFling: true,
//           onRender: (pages) {
//             setState(() {
//               _totalPages = pages ?? 0;
//               _isReady = true;
//             });
//           },
//           onPageChanged: (page, total) {
//             setState(() {
//               _currentPage = page ?? 0;
//               _totalPages = total ?? 0;
//             });
//           },
//           onViewCreated: (controller) {
//             _pdfController = controller;
//           },
//           onError: (error) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                   content: Text('PDF error: $error'),
//                   backgroundColor: Colors.red),
//             );
//           },
//         ),
//         if (!_isReady)
//           const Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircularProgressIndicator(color: Color(0xFFB388FF)),
//                 SizedBox(height: 12),
//                 Text('Loading PDF...',
//                     style: TextStyle(
//                         color: Colors.white54, fontSize: 13)),
//               ],
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:dio/dio.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:itechskill_app/services/api_service.dart';

// ─────────────────────────────────────────────
// File type helper
// ─────────────────────────────────────────────

enum _FileType { pdf, excel, word, image, other }

_FileType _detectFileType(String url) {
  final lower = url.toLowerCase().split('?').first; // strip query params
  if (lower.endsWith('.pdf')) return _FileType.pdf;
  if (lower.endsWith('.xlsx') ||
      lower.endsWith('.xls') ||
      lower.endsWith('.csv')) return _FileType.excel;
  if (lower.endsWith('.docx') || lower.endsWith('.doc')) return _FileType.word;
  if (lower.endsWith('.png') ||
      lower.endsWith('.jpg') ||
      lower.endsWith('.jpeg')) return _FileType.image;
  return _FileType.other;
}

// ─────────────────────────────────────────────
// CourseVideoScreen
// ─────────────────────────────────────────────

class CourseVideoScreen extends StatefulWidget {
  final String courseId;
  final String courseTitle;
  final String thumbnailUrl;

  const CourseVideoScreen({
    Key? key,
    required this.courseId,
    required this.courseTitle,
    required this.thumbnailUrl,
  }) : super(key: key);

  @override
  State<CourseVideoScreen> createState() => _CourseVideoScreenState();
}

class _CourseVideoScreenState extends State<CourseVideoScreen> {
  VideoPlayerController? _controller;
  bool _isLoading = true;
  String? _error;
  List<dynamic> _lectures = [];
  int _currentIndex = 0;
  String? _currentVideoUrl;
  bool _showControls = true;

  bool _isFullscreen = false;
  bool _showingPdfMode = false;

  static const Color _primary = Color(0xFF3D1A6E);
  static const Color _primaryLight = Color(0xFF6A3BA5);
  static const Color _accent = Color(0xFFB388FF);
  static const Color _bg = Color(0xFF0D0D1A);
  static const Color _surface = Color(0xFF1A1A2E);
  static const Color _card = Color(0xFF16213E);

  @override
  void initState() {
    super.initState();
    _loadLectures();
  }

  @override
  void dispose() {
    _exitFullscreen();
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _enterFullscreen() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (mounted) setState(() => _isFullscreen = true);
  }

  Future<void> _exitFullscreen() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    if (mounted) setState(() => _isFullscreen = false);
  }

  void _toggleFullscreen() =>
      _isFullscreen ? _exitFullscreen() : _enterFullscreen();

  // ── Load lectures ─────────────────────────────────────────

  Future<void> _loadLectures() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final studentData = await ApiService.getUserData();
      final studentId = studentData?['_id'] ?? '';

      final response = await ApiService.get(
        'lectures/course/${widget.courseId}?studentId=$studentId',
      ).timeout(const Duration(seconds: 15));

      List<dynamic> lectures = [];
      if (response is Map) {
        lectures = (response['lectures'] ?? response['data'] ?? []) as List;
      } else if (response is List) {
        lectures = response;
      }

      if (lectures.isEmpty) {
        setState(() {
          _error = 'No lectures found.';
          _isLoading = false;
        });
        return;
      }

      setState(() => _lectures = lectures);
      await _loadVideo(0);
    } catch (e) {
      setState(() {
        _error = 'Failed to fetch lectures.\nError: $e';
        _isLoading = false;
      });
    }
  }

  // ── Load video / detect assignment mode ───────────────────

  Future<void> _loadVideo(int index) async {
    if (index < 0 || index >= _lectures.length) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _showingPdfMode = false;
    });

    final old = _controller;
    setState(() => _controller = null);
    await old?.dispose();

    final lecture = _lectures[index] as Map<String, dynamic>;
    final bool hasPdf = _lectureHasPdf(lecture);

    // isAssignment: explicit flag OR type/tag says so OR has a file but no video
    final String typeStr = lecture['type']?.toString().toLowerCase() ?? '';
    final String tagStr  = lecture['tag']?.toString().toLowerCase() ?? '';
    final bool isAssignment = lecture['isAssignment'] == true ||
        typeStr == 'assignment' || typeStr == 'excel' ||
        typeStr == 'pdf'        || typeStr == 'file'  ||
        tagStr  == 'excel'      || tagStr  == 'pdf'   ||
        (hasPdf &&
            (lecture['videoPath'] == null ||
                lecture['videoPath'].toString().isEmpty));

    debugPrint('📚 Lecture[$index]: hasPdf=\$hasPdf isAssignment=\$isAssignment type=\$typeStr tag=\$tagStr');

    if (isAssignment && hasPdf) {
      setState(() {
        _currentIndex = index;
        _isLoading = false;
        _showingPdfMode = true;
      });
      return;
    }

    final lectureId = lecture['_id']?.toString() ?? '';
    debugPrint('🎬 Getting signed URL for lecture: $lectureId');

    try {
      final token = await ApiService.getToken();
      final response = await ApiService.getWithHeaders(
        'lectures/stream/video/$lectureId',
        headers: {'Authorization': 'Bearer $token'},
      );

      final signedUrl = response is Map<String, dynamic>
          ? response['url']?.toString() ?? ''
          : '';

      if (signedUrl.isEmpty) {
        if (hasPdf) {
          setState(() {
            _currentIndex = index;
            _isLoading = false;
            _showingPdfMode = true;
          });
          return;
        }
        setState(() {
          _error =
              'No video found for this lecture.\nPlease upload a video from the admin panel.';
          _isLoading = false;
        });
        return;
      }

      setState(() => _currentVideoUrl = signedUrl);

      final headers = <String, String>{
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      final controller = VideoPlayerController.networkUrl(
        Uri.parse(signedUrl),
        httpHeaders: headers,
      );

      controller.addListener(() {
        if (controller.value.hasError && mounted && _error == null) {
          setState(() {
            _error =
                'Failed to load video.\n${controller.value.errorDescription}';
            _isLoading = false;
          });
        }
      });

      await controller.initialize().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          controller.dispose();
          throw Exception('Video timed out.');
        },
      );

      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _currentIndex = index;
        _isLoading = false;
        _showingPdfMode = false;
      });

      await _controller!.play();
    } catch (e) {
      debugPrint('❌ Video load error: $e');
      if (mounted) {
        if (hasPdf) {
          setState(() {
            _currentIndex = index;
            _isLoading = false;
            _showingPdfMode = true;
          });
          return;
        }
        setState(() {
          _error = 'Failed to load video.\n\n$e';
          _isLoading = false;
        });
      }
    }
  }

  // ── PDF/file detection ────────────────────────────────────

  /// Returns true if this lecture has ANY attached file (PDF, Excel, Word, etc.)
  bool _lectureHasPdf(Map<String, dynamic> lecture) {
    // Log full lecture so you can confirm exact field names from your backend
    debugPrint('📋 Lecture keys: \${lecture.keys.toList()}');
    debugPrint('📋 Lecture: \$lecture');

    // Boolean flag
    if (lecture['hasPdf'] == true) return true;

    // Every possible file path/url field your backend might send
    const pathFields = [
      'pdfPath', 'pdf', 'filePath', 'file', 'assignmentFile',
      'excelPath', 'excel', 'docPath', 'attachmentPath', 'attachment',
      'resourcePath', 'resource', 'materialPath', 'material',
      'downloadUrl', 'fileUrl',
    ];
    for (final field in pathFields) {
      final val = lecture[field];
      if (val != null && val.toString().isNotEmpty) return true;
    }

    // Type/tag/contentType flags
    final type        = lecture['type']?.toString().toLowerCase() ?? '';
    final tag         = lecture['tag']?.toString().toLowerCase() ?? '';
    final contentType = lecture['contentType']?.toString().toLowerCase() ?? '';
    if (type == 'assignment' || type == 'excel' || type == 'pdf' ||
        type == 'word'  || type == 'file' ||
        tag  == 'excel' || tag  == 'pdf'  ||
        contentType.contains('excel') ||
        contentType.contains('spreadsheet')) {
      return true;
    }

    return false;
  }

  /// Returns the actual file path/URL from whichever field the backend uses.
  String _getLectureFilePath(Map<String, dynamic> lecture) {
    const pathFields = [
      'pdfPath', 'pdf', 'filePath', 'file', 'assignmentFile',
      'excelPath', 'excel', 'docPath', 'attachmentPath', 'attachment',
      'resourcePath', 'resource', 'materialPath', 'material',
      'downloadUrl', 'fileUrl',
    ];
    for (final field in pathFields) {
      final val = lecture[field];
      if (val != null && val.toString().isNotEmpty && val != true) {
        return val.toString();
      }
    }
    return '';
  }

  // ── MAIN open-file method: handles PDF, Excel, Word, etc. ─

  Future<void> _openPDF(Map<String, dynamic> lecture) async {
    final lectureId = lecture['_id']?.toString() ?? '';
    if (lectureId.isEmpty) {
      _showSnack('Invalid lecture ID', isError: true);
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: _accent),
      ),
    );

    try {
      final token = await ApiService.getToken();
      final dio = Dio();

      // ── Step 1: get signed URL from backend ───────────────
      final response = await dio.get(
        'https://itechskill.com/api/lectures/stream/pdf/$lectureId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (mounted) Navigator.of(context).pop(); // close loading

      final data = response.data;
      if (data['success'] != true || data['url'] == null) {
        throw data['message'] ?? 'Failed to get file URL';
      }

      String fileUrl = data['url'].toString();
      fileUrl = fileUrl.replaceFirst(RegExp(r'^http:'), 'https:');

      // ── Step 2: detect file type from URL ─────────────────
      final fileType = _detectFileType(fileUrl);

      debugPrint('📄 File URL: $fileUrl');
      debugPrint('📄 File type: $fileType');

      switch (fileType) {
        case _FileType.pdf:
          // Open in-app PDF viewer
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SecurePDFViewer(
                pdfUrl: fileUrl,
                title: lecture['title']?.toString() ?? 'Assignment PDF',
              ),
            ),
          );
          break;

        case _FileType.excel:
        case _FileType.word:
        case _FileType.other:
          // ── Open Excel/Word/unknown in external app or browser ──
          // Try Google Docs Viewer as fallback (works for xlsx, docx)
          await _openInExternalApp(fileUrl, lecture['title']?.toString());
          break;

        case _FileType.image:
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => _ImageViewer(
                imageUrl: fileUrl,
                title: lecture['title']?.toString() ?? 'File',
              ),
            ),
          );
          break;
      }
    } catch (e) {
      if (mounted) {
        try {
          Navigator.of(context).pop();
        } catch (_) {}
      }
      _showSnack('Error opening file: $e', isError: true);
    }
  }

  // ── Open file externally ──────────────────────────────────
  Future<void> _openInExternalApp(String fileUrl, String? title) async {
    // First try: direct URL (device has an app that handles xlsx)
    final uri = Uri.parse(fileUrl);
    bool launched = false;

    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}

    if (!launched) {
      // Second try: Google Docs online viewer (handles xlsx, docx, ppt)
      final googleDocsUrl = Uri.parse(
        'https://docs.google.com/viewer?url=${Uri.encodeComponent(fileUrl)}',
      );
      try {
        launched =
            await launchUrl(googleDocsUrl, mode: LaunchMode.externalApplication);
      } catch (_) {}
    }

    if (!launched && mounted) {
      _showSnack(
        'Could not open file. Please install a file viewer app.',
        isError: true,
      );
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (_isFullscreen) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(child: _buildVideoPlayerContent()),
            Positioned(
              top: 16,
              right: 16,
              child: SafeArea(
                child: GestureDetector(
                  onTap: _exitFullscreen,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.fullscreen_exit_rounded,
                        color: Colors.white, size: 24),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildVideoSection(),
            _buildPlaylistHeader(),
            Expanded(child: _buildPlaylist()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [_primary, _primaryLight]),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios,
                color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.courseTitle,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis),
                if (_lectures.isNotEmpty)
                  Text('${_lectures.length} Lectures',
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection() {
    final maxVideoHeight = MediaQuery.of(context).size.height * 0.30;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxVideoHeight),
      child: Container(
        color: Colors.black,
        child: _isLoading
            ? _buildVideoLoader()
            : _showingPdfMode
                ? _buildPdfVideoArea()
                : _error != null
                    ? _buildErrorWidget()
                    : (_controller != null &&
                            _controller!.value.isInitialized)
                        ? _buildVideoPlayer()
                        : _buildVideoPlaceholder(),
      ),
    );
  }

  Widget _buildPdfVideoArea() {
    final lecture = _lectures.isNotEmpty
        ? _lectures[_currentIndex] as Map<String, dynamic>
        : null;

    // Detect icon/label based on known file type in lecture data
    final pdfPath = lecture != null ? _getLectureFilePath(lecture) : '';
    final fileType = _detectFileType(pdfPath);

    IconData fileIcon;
    String fileLabel;
    Color fileColor;

    switch (fileType) {
      case _FileType.excel:
        fileIcon = Icons.table_chart_rounded;
        fileLabel = 'Tap to Open Excel File';
        fileColor = Colors.green;
        break;
      case _FileType.word:
        fileIcon = Icons.description_rounded;
        fileLabel = 'Tap to Open Word File';
        fileColor = Colors.blue;
        break;
      default:
        fileIcon = Icons.picture_as_pdf_rounded;
        fileLabel = 'Tap to Open PDF';
        fileColor = Colors.red;
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: GestureDetector(
        onTap: lecture != null ? () => _openPDF(lecture) : null,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1A0A2E), Color(0xFF0A1A2E)],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: fileColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: fileColor.withOpacity(0.4), width: 2),
                  boxShadow: [
                    BoxShadow(
                        color: fileColor.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 4),
                  ],
                ),
                child: Icon(fileIcon, color: fileColor, size: 38),
              ),
              const SizedBox(height: 14),
              Text(
                lecture?['title']?.toString() ?? 'Assignment',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  color: fileColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: fileColor.withOpacity(0.4)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.touch_app_rounded,
                        color: fileColor, size: 14),
                    const SizedBox(width: 5),
                    Text(fileLabel,
                        style: TextStyle(
                            color: fileColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoLoader() {
    return const AspectRatio(
      aspectRatio: 16 / 9,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: _accent),
            SizedBox(height: 12),
            Text('Loading...',
                style: TextStyle(color: Colors.white54, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        padding: const EdgeInsets.all(16),
        color: _surface,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              const Icon(Icons.error_outline,
                  color: Colors.redAccent, size: 36),
              const SizedBox(height: 10),
              Text(_error!,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 11),
                  textAlign: TextAlign.center),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _loadLectures,
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Retry'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white),
                  ),
                  if (_lectures.isNotEmpty &&
                      _currentIndex < _lectures.length - 1) ...[
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () => _loadVideo(_currentIndex + 1),
                      icon: const Icon(Icons.skip_next,
                          size: 16, color: Colors.white70),
                      label: const Text('Skip',
                          style: TextStyle(color: Colors.white70)),
                      style: OutlinedButton.styleFrom(
                          side:
                              const BorderSide(color: Colors.white24)),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPlaceholder() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(fit: StackFit.expand, children: [
        if (widget.thumbnailUrl.isNotEmpty)
          Image.network(widget.thumbnailUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: _surface))
        else
          Container(color: _surface),
        Container(
          color: Colors.black.withOpacity(0.4),
          child: Center(
            child: Icon(Icons.play_circle_outline,
                color: Colors.white.withOpacity(0.8), size: 64),
          ),
        ),
      ]),
    );
  }

  Widget _buildVideoPlayerContent() {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const SizedBox.shrink();
    }
    return AspectRatio(
      aspectRatio: _controller!.value.aspectRatio,
      child: VideoPlayer(_controller!),
    );
  }

  Widget _buildVideoPlayer() {
    return GestureDetector(
      onTap: () => setState(() => _showControls = !_showControls),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          _buildVideoPlayerContent(),
          if (_showControls) _buildPlayerControls(),
        ],
      ),
    );
  }

  Widget _buildPlayerControls() {
    return Container(
      color: Colors.black54,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          VideoProgressIndicator(
            _controller!,
            allowScrubbing: true,
            colors: const VideoProgressColors(
                playedColor: _accent,
                bufferedColor: Colors.white30,
                backgroundColor: Colors.white10),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.skip_previous_rounded,
                      color: Colors.white, size: 28),
                  onPressed: _currentIndex > 0
                      ? () => _loadVideo(_currentIndex - 1)
                      : null,
                ),
                IconButton(
                  icon: Icon(
                      _controller!.value.isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 36),
                  onPressed: () => setState(() {
                    _controller!.value.isPlaying
                        ? _controller!.pause()
                        : _controller!.play();
                  }),
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next_rounded,
                      color: Colors.white, size: 28),
                  onPressed: _currentIndex < _lectures.length - 1
                      ? () => _loadVideo(_currentIndex + 1)
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.replay_rounded,
                      color: Colors.white, size: 24),
                  onPressed: () =>
                      _controller!.seekTo(Duration.zero),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(
                    _isFullscreen
                        ? Icons.fullscreen_exit_rounded
                        : Icons.fullscreen_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                  onPressed: _toggleFullscreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaylistHeader() {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      color: _surface,
      child: Row(
        children: [
          Container(
              width: 4,
              height: 18,
              decoration: BoxDecoration(
                  color: _accent,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 10),
          const Text('Course Playlist',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700)),
          const Spacer(),
          if (_lectures.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                  color: _accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border:
                      Border.all(color: _accent.withOpacity(0.3))),
              child: Text('${_lectures.length} lectures',
                  style: TextStyle(
                      color: _accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
            ),
        ],
      ),
    );
  }

  Widget _buildPlaylist() {
    if (_lectures.isEmpty && !_isLoading) {
      return Center(
          child: Text('No lectures available',
              style: TextStyle(
                  color: Colors.white.withOpacity(0.4))));
    }

    return Container(
      color: _bg,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _lectures.length,
        itemBuilder: (context, index) {
          final lecture =
              _lectures[index] as Map<String, dynamic>;
          final bool isSelected = index == _currentIndex;
          final bool hasPdf = _lectureHasPdf(lecture);

          final bool isAssignment =
              lecture['isAssignment'] == true ||
                  lecture['type'] == 'assignment' ||
                  (hasPdf &&
                      (lecture['videoPath'] == null ||
                          lecture['videoPath']
                              .toString()
                              .isEmpty));

          // Detect file type for icon in list
          final pdfPath = _getLectureFilePath(lecture);
          final fileType = _detectFileType(pdfPath);

          IconData assignmentIcon;
          Color assignmentColor;
          String assignmentLabel;
          switch (fileType) {
            case _FileType.excel:
              assignmentIcon = Icons.table_chart_rounded;
              assignmentColor = Colors.green;
              assignmentLabel = 'Excel File';
              break;
            case _FileType.word:
              assignmentIcon = Icons.description_rounded;
              assignmentColor = Colors.blue;
              assignmentLabel = 'Word File';
              break;
            default:
              assignmentIcon = Icons.picture_as_pdf_rounded;
              assignmentColor = Colors.red;
              assignmentLabel = 'Assignment';
          }

          return GestureDetector(
            onTap: () => _loadVideo(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected
                    ? (isAssignment
                        ? assignmentColor.withOpacity(0.15)
                        : _primary.withOpacity(0.25))
                    : _card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: isSelected
                        ? (isAssignment
                            ? assignmentColor.withOpacity(0.5)
                            : _accent.withOpacity(0.5))
                        : Colors.transparent,
                    width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Left icon
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? (isAssignment
                                ? LinearGradient(colors: [
                                    assignmentColor
                                        .withOpacity(0.6),
                                    assignmentColor
                                        .withOpacity(0.3)
                                  ])
                                : const LinearGradient(colors: [
                                    _primary,
                                    _primaryLight
                                  ]))
                            : (isAssignment
                                ? LinearGradient(colors: [
                                    assignmentColor
                                        .withOpacity(0.1),
                                    Colors.transparent
                                  ])
                                : LinearGradient(colors: [
                                    Colors.green.withOpacity(0.15),
                                    Colors.transparent
                                  ])),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isSelected
                                ? (isAssignment
                                    ? assignmentColor
                                        .withOpacity(0.5)
                                    : _accent.withOpacity(0.4))
                                : (isAssignment
                                    ? assignmentColor
                                        .withOpacity(0.3)
                                    : Colors.green
                                        .withOpacity(0.3))),
                      ),
                      child: Center(
                        child: isSelected
                            ? Icon(
                                isAssignment
                                    ? assignmentIcon
                                    : Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 22)
                            : (isAssignment
                                ? Icon(assignmentIcon,
                                    color: assignmentColor,
                                    size: 20)
                                : Text('${index + 1}',
                                    style: TextStyle(
                                        color:
                                            Colors.green.shade300,
                                        fontSize: 13,
                                        fontWeight:
                                            FontWeight.w700))),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            lecture['title'] ??
                                'Lecture ${index + 1}',
                            style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white
                                        .withOpacity(0.85),
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                  isAssignment
                                      ? assignmentIcon
                                      : (isSelected
                                          ? Icons
                                              .play_circle_rounded
                                          : Icons
                                              .ondemand_video_rounded),
                                  size: 12,
                                  color: isAssignment
                                      ? assignmentColor
                                      : (isSelected
                                          ? _accent
                                          : Colors
                                              .green.shade400)),
                              const SizedBox(width: 4),
                              Text(
                                isAssignment
                                    ? (isSelected
                                        ? '$assignmentLabel (open)'
                                        : assignmentLabel)
                                    : (isSelected
                                        ? 'Now Playing'
                                        : 'Tap to play'),
                                style: TextStyle(
                                    fontSize: 11,
                                    color: isAssignment
                                        ? assignmentColor
                                        : (isSelected
                                            ? _accent
                                            : Colors
                                                .green.shade400)),
                              ),
                              if (!isAssignment && hasPdf) ...[
                                const SizedBox(width: 8),
                                const Icon(
                                    Icons.picture_as_pdf,
                                    size: 12,
                                    color: Colors.orangeAccent),
                                const SizedBox(width: 3),
                                const Text('PDF',
                                    style: TextStyle(
                                        fontSize: 10,
                                        color:
                                            Colors.orangeAccent)),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (!isAssignment && hasPdf)
                      IconButton(
                        icon: const Icon(Icons.picture_as_pdf,
                            color: Colors.orangeAccent, size: 20),
                        onPressed: () => _openPDF(lecture),
                        tooltip: 'Open PDF',
                      ),
                    if (isAssignment && isSelected)
                      Icon(Icons.open_in_new_rounded,
                          color: assignmentColor, size: 18),
                    if (!isAssignment && isSelected)
                      const Icon(Icons.equalizer_rounded,
                          color: _accent, size: 18),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Secure PDF Viewer (download then render)
// ─────────────────────────────────────────────

class SecurePDFViewer extends StatefulWidget {
  final String pdfUrl;
  final String title;

  const SecurePDFViewer({
    Key? key,
    required this.pdfUrl,
    this.title = 'Assignment PDF',
  }) : super(key: key);

  @override
  State<SecurePDFViewer> createState() => _SecurePDFViewerState();
}

class _SecurePDFViewerState extends State<SecurePDFViewer> {
  int _totalPages = 0;
  int _currentPage = 0;
  bool _isReady = false;
  bool _isDownloading = true;
  String? _localPath;
  String? _downloadError;
  PDFViewController? _pdfController;

  @override
  void initState() {
    super.initState();
    _downloadPdf();
  }

  Future<void> _downloadPdf() async {
    try {
      final dir = await getTemporaryDirectory();
      final fileName =
          widget.pdfUrl.split('/').last.split('?').first;
      final localPath = '${dir.path}/$fileName';
      final file = File(localPath);

      if (!file.existsSync()) {
        await Dio().download(widget.pdfUrl, localPath);
      }

      if (mounted) {
        setState(() {
          _localPath = localPath;
          _isDownloading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _downloadError = 'Failed to load PDF: $e';
          _isDownloading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        title: Text(widget.title,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600),
            overflow: TextOverflow.ellipsis),
        backgroundColor: const Color(0xFF3D1A6E),
        foregroundColor: Colors.white,
        actions: [
          if (_isReady && _totalPages > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text('${_currentPage + 1} / $_totalPages',
                    style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w500)),
              ),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_downloadError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline,
                  color: Colors.red, size: 48),
              const SizedBox(height: 12),
              Text(_downloadError!,
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13),
                  textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _downloadError = null;
                    _isDownloading = true;
                  });
                  _downloadPdf();
                },
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3D1A6E),
                    foregroundColor: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    if (_isDownloading || _localPath == null) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFFB388FF)),
            SizedBox(height: 12),
            Text('Downloading PDF...',
                style: TextStyle(
                    color: Colors.white54, fontSize: 13)),
          ],
        ),
      );
    }

    return Stack(
      children: [
        PDFView(
          filePath: _localPath!,
          enableSwipe: true,
          swipeHorizontal: false,
          autoSpacing: true,
          pageFling: true,
          onRender: (pages) => setState(() {
            _totalPages = pages ?? 0;
            _isReady = true;
          }),
          onPageChanged: (page, total) => setState(() {
            _currentPage = page ?? 0;
            _totalPages = total ?? 0;
          }),
          onViewCreated: (c) => _pdfController = c,
          onError: (error) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('PDF error: $error'),
                backgroundColor: Colors.red));
          },
        ),
        if (!_isReady)
          const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                    color: Color(0xFFB388FF)),
                SizedBox(height: 12),
                Text('Loading PDF...',
                    style: TextStyle(
                        color: Colors.white54, fontSize: 13)),
              ],
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Simple Image Viewer
// ─────────────────────────────────────────────

class _ImageViewer extends StatelessWidget {
  final String imageUrl;
  final String title;

  const _ImageViewer({required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF3D1A6E),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.network(imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                  Icons.broken_image,
                  color: Colors.white54,
                  size: 64)),
        ),
      ),
    );
  }
}