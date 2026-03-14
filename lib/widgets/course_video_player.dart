// widgets/course_video_player.dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:itechskill_app/services/auth_service.dart';

class CourseVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final Map<String, String>? customHeaders;
  
  const CourseVideoPlayer({
    Key? key,
    required this.videoUrl,
    this.customHeaders,
  }) : super(key: key);

  @override
  _CourseVideoPlayerState createState() => _CourseVideoPlayerState();
}

class _CourseVideoPlayerState extends State<CourseVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  Future<void> _initializePlayer() async {
    try {
      print('🎬 Initializing video player for: ${widget.videoUrl}');
      
      // Get authentication headers from AuthService
      final headers = await _getHeaders();
      
      print('📋 Using headers: $headers');

      // Create controller with headers
      _videoPlayerController = VideoPlayerController.network(
        widget.videoUrl,
        httpHeaders: headers,
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: true,
        ),
      );

      // Add error listener before initializing
      _videoPlayerController.addListener(() {
        if (_videoPlayerController.value.hasError) {
          print('❌ Video player error: ${_videoPlayerController.value.errorDescription}');
          if (mounted) {
            setState(() {
              _errorMessage = _videoPlayerController.value.errorDescription;
            });
          }
        }
      });

      // Initialize controller
      await _videoPlayerController.initialize();
      
      if (!mounted) return;

      // Create Chewie controller for better UI
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        autoPlay: true,
        looping: false,
        aspectRatio: _videoPlayerController.value.aspectRatio,
        allowFullScreen: true,
        allowMuting: true,
        placeholder: Container(
          color: Colors.black,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
        errorBuilder: (context, errorMessage) {
          print('❌ Chewie error: $errorMessage');
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 48),
                SizedBox(height: 16),
                Text(
                  'Error loading video',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  errorMessage,
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _retry,
                  child: Text('Retry'),
                ),
              ],
            ),
          );
        },
      );

      setState(() {
        _isInitialized = true;
      });

      print('✅ Video player initialized successfully');

    } catch (e, stackTrace) {
      print('❌ Error initializing video player: $e');
      print(stackTrace);
      
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
        });
      }
    }
  }

  Future<Map<String, String>> _getHeaders() async {
    // If custom headers are provided, use them
    if (widget.customHeaders != null) {
      return widget.customHeaders!;
    }

    // Get token from AuthService
    final token = await AuthService.getToken();
    
    // Build headers with token if available
    final headers = {
      'Accept': 'application/json, video/mp4',
      'User-Agent': 'itechskill-app/1.0',
    };

    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
      print('✅ Added Authorization header with token');
    } else {
      print('⚠️ No token available for video request');
    }

    // Try to get cookies if needed
    // headers['Cookie'] = 'your_cookie_here';

    return headers;
  }

  void _retry() {
    setState(() {
      _errorMessage = null;
      _isInitialized = false;
    });
    _initializePlayer();
  }

  @override
  Widget build(BuildContext context) {
    if (_errorMessage != null) {
      return Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 48),
              SizedBox(height: 16),
              Text(
                'Failed to load video',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  _getUserFriendlyError(_errorMessage!),
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _retry,
                child: Text('Retry'),
              ),
              if (_errorMessage!.contains('401') || _errorMessage!.contains('403'))
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    'Please log in again',
                    style: TextStyle(color: Colors.amber, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    if (!_isInitialized || _chewieController == null) {
      return Container(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text(
                'Loading video...',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    return Chewie(
      controller: _chewieController!,
    );
  }

  String _getUserFriendlyError(String error) {
    if (error.contains('401')) {
      return 'Authentication failed. Please log in again.';
    } else if (error.contains('403')) {
      return 'You don\'t have permission to access this video.';
    } else if (error.contains('404')) {
      return 'Video not found.';
    } else if (error.contains('Network') || error.contains('Socket')) {
      return 'Network error. Please check your internet connection.';
    } else if (error.contains('timed out')) {
      return 'Connection timed out. Please try again.';
    }
    return error;
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }
}