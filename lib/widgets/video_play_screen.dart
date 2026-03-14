import 'package:flutter/material.dart';
import 'dart:math'; // Add this import for min() function
import 'package:itechskill_app/widgets/course_video_player.dart';
import 'package:itechskill_app/widgets/video_diagnostic.dart';
import 'package:itechskill_app/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VideoPlayScreen extends StatefulWidget {
  final String videoUrl;
  final String videoTitle;
  
  const VideoPlayScreen({
    Key? key,
    required this.videoUrl,
    required this.videoTitle,
  }) : super(key: key);

  @override
  _VideoPlayScreenState createState() => _VideoPlayScreenState();
}

class _VideoPlayScreenState extends State<VideoPlayScreen> {
  bool _showDiagnostic = false;
  String? _token;

  @override
  void initState() {
    super.initState();
    _loadToken();
    // Call test when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _testVideoApi();
    });
  }

  Future<void> _loadToken() async {
    final token = await AuthService.getToken();
    setState(() {
      _token = token;
    });
  }

  // Fixed _testVideoApi method with correct min() usage
  Future<void> _testVideoApi() async {
    print('🔍 ===== STARTING VIDEO API TEST =====');
    final token = await AuthService.getToken();
    print('🔑 Token exists: ${token != null}');
    print('🔑 Video URL: ${widget.videoUrl}');
    
    if (token == null) {
      print('❌ No token found - user might not be logged in');
      return;
    }
    
    try {
      print('📤 Making request to: ${widget.videoUrl}');
      
      final response = await http.get(
        Uri.parse(widget.videoUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      
      print('📥 Status Code: ${response.statusCode}');
      print('📥 Response Headers: ${response.headers}');
      
      if (response.statusCode == 200) {
        // Check if response is JSON
        try {
          final data = jsonDecode(response.body);
          print('✅ Response is JSON');
          print('🔑 Response keys: ${data.keys}');
          
          // Show first few values - FIXED LINE HERE
          data.forEach((key, value) {
            if (value is String) {
              // Fixed: Use min function correctly
              int substringLength = min(50, value.length);
              print('   - $key: ${value.substring(0, substringLength)}...');
            } else {
              print('   - $key: $value');
            }
          });
          
          // Check if any key contains a video URL
          final possibleVideoUrls = <String>[];
          data.forEach((key, value) {
            if (value is String && (value.contains('.mp4') || 
                value.contains('.m3u8') || 
                value.contains('video') ||
                value.contains('cdn'))) {
              possibleVideoUrls.add('$key: $value');
            }
          });
          
          if (possibleVideoUrls.isNotEmpty) {
            print('🎯 Possible video URLs found:');
            possibleVideoUrls.forEach((url) => print('   - $url'));
          } else {
            print('⚠️ No obvious video URL fields found');
          }
          
        } catch (e) {
          // Not JSON, might be direct video
          print('❌ Not JSON - might be direct video');
          // Fixed: Use min function correctly
          int displayLength = min(100, response.body.length);
          print('📥 First 100 chars: ${response.body.substring(0, displayLength)}');
        }
      } else {
        print('❌ Request failed with status: ${response.statusCode}');
        print('📥 Error body: ${response.body}');
      }
      
      print('🔍 ===== TEST COMPLETE =====');
      
    } catch (e) {
      print('❌ Network error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.videoTitle,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: () {
              setState(() {
                _showDiagnostic = !_showDiagnostic;
              });
            },
          ),
          // Manual test button
          IconButton(
            icon: const Icon(Icons.play_arrow),
            onPressed: _testVideoApi,
            tooltip: 'Test Video API',
          ),
        ],
      ),
      body: Column(
        children: [
          // Video Player Section
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.black,
            child: _token == null
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text(
                          'Loading token...',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  )
                : CourseVideoPlayer(
                    videoUrl: widget.videoUrl,
                    customHeaders: {
                      'Authorization': 'Bearer $_token',
                      'Accept': 'application/json, video/mp4',
                    },
                  ),
          ),
          
          // Diagnostic Section
          if (_showDiagnostic)
            VideoDiagnostic(videoUrl: widget.videoUrl),
          
          // Video Info Section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.videoTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Course Video',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'About this video:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This video is part of the course curriculum. '
                    'Watch the full video to learn more about the topic.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}