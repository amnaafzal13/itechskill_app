import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:itechskill_app/services/api_service.dart';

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

  Future<void> _loadLectures() async {
  try {
    setState(() { _isLoading = true; _error = null; });

    // ✅ FIXED: correct endpoint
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
      setState(() { _error = 'No lectures found.'; _isLoading = false; });
      return;
    }

    setState(() => _lectures = lectures);
    await _loadVideo(0);
  } catch (e) {
    setState(() { _error = 'Failed to fetch lectures.\nError: $e'; _isLoading = false; });
  }
}

  /// ✅ FIXED: Extracts video URL from lecture object.
  /// Uses production URL directly — NO local IP replacement.
String _extractVideoUrl(Map<String, dynamic> lecture) {
  // ✅ videoUrl is always empty, videoPath is the real one
  final videoPath = lecture['videoPath']?.toString() ?? '';
  if (videoPath.isNotEmpty && videoPath != 'null') {
    final fullUrl = 'https://itechskill.com$videoPath';
    debugPrint('✅ Video URL: $fullUrl');
    return fullUrl;
  }

  // fallback
  final videoUrl = lecture['videoUrl']?.toString() ?? '';
  if (videoUrl.isNotEmpty && videoUrl != 'null' && videoUrl.startsWith('http')) {
    return videoUrl;
  }

  debugPrint('❌ No video URL for: ${lecture['title']}');
  return '';
}

  Future<void> _loadVideo(int index) async {
    if (index < 0 || index >= _lectures.length) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    final old = _controller;
    setState(() => _controller = null);
    await old?.dispose();

    final lecture = _lectures[index] as Map<String, dynamic>;
    final url = _extractVideoUrl(lecture);

    debugPrint('🎬 Loading video [$index]: $url');

    if (url.isEmpty) {
      setState(() {
        _error =
            'No video found for this lecture.\nPlease upload a video from the admin panel.';
        _isLoading = false;
      });
      return;
    }

    setState(() => _currentVideoUrl = url);

    try {
      final token = await ApiService.getToken();
      final headers = <String, String>{
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      final controller = VideoPlayerController.networkUrl(
        Uri.parse(url),
        httpHeaders: headers,
      );

      controller.addListener(() {
        if (controller.value.hasError && mounted && _error == null) {
          debugPrint('❌ Player error: ${controller.value.errorDescription}');
          setState(() {
            _error =
                'Failed to load video.\nError: ${controller.value.errorDescription}\n\nURL: $url';
            _isLoading = false;
          });
        }
      });

      await controller.initialize().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          controller.dispose();
          throw Exception('Video timed out.\nURL: $url');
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
      });

      await _controller!.play();
    } catch (e) {
      debugPrint('❌ Video load error: $e');
      if (mounted) {
        setState(() {
          _error = 'Failed to load video.\n\n$e\n\nURL: $url';
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.courseTitle,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
                if (_lectures.isNotEmpty)
                  Text(
                    '${_lectures.length} Lectures',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.7), fontSize: 12),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection() {
    return Container(
      color: Colors.black,
      child: _isLoading
          ? _buildVideoLoader()
          : _error != null
              ? _buildErrorWidget()
              : (_controller != null && _controller!.value.isInitialized)
                  ? _buildVideoPlayer()
                  : _buildVideoPlaceholder(),
    );
  }

  Widget _buildVideoLoader() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        color: _surface,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: _accent),
              const SizedBox(height: 12),
              const Text('Loading video...',
                  style: TextStyle(color: Colors.white54, fontSize: 13)),
              if (_currentVideoUrl != null) ...[
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    _currentVideoUrl!,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.25), fontSize: 9),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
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
              const Icon(Icons.error_outline, color: Colors.redAccent, size: 36),
              const SizedBox(height: 10),
              Text(_error!,
                  style:
                      const TextStyle(color: Colors.white70, fontSize: 11),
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
                          side: const BorderSide(color: Colors.white24)),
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
              errorBuilder: (_, __, ___) => Container(color: _surface))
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

  Widget _buildVideoPlayer() {
    return GestureDetector(
      onTap: () => setState(() => _showControls = !_showControls),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          AspectRatio(
              aspectRatio: _controller!.value.aspectRatio,
              child: VideoPlayer(_controller!)),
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                  onPressed: () => _controller!.seekTo(Duration.zero),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
              style:
                  TextStyle(color: Colors.white.withOpacity(0.4))));
    }

    return Container(
      color: _bg,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _lectures.length,
        itemBuilder: (context, index) {
          final lecture = _lectures[index] as Map<String, dynamic>;
          final bool isSelected = index == _currentIndex;
          final hasVideo = _extractVideoUrl(lecture).isNotEmpty;

          return GestureDetector(
            onTap: hasVideo ? () => _loadVideo(index) : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected
                    ? _primary.withOpacity(0.25)
                    : _card,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: isSelected
                        ? _accent.withOpacity(0.5)
                        : Colors.transparent,
                    width: 1.5),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [_primary, _primaryLight])
                            : LinearGradient(colors: [
                                hasVideo
                                    ? Colors.green.withOpacity(0.15)
                                    : Colors.grey.withOpacity(0.1),
                                Colors.transparent
                              ]),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isSelected
                                ? _accent.withOpacity(0.4)
                                : hasVideo
                                    ? Colors.green.withOpacity(0.3)
                                    : Colors.white.withOpacity(0.05)),
                      ),
                      child: Center(
                        child: isSelected
                            ? const Icon(Icons.play_arrow_rounded,
                                color: Colors.white, size: 22)
                            : Text('${index + 1}',
                                style: TextStyle(
                                    color: hasVideo
                                        ? Colors.green.shade300
                                        : Colors.white38,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lecture['title'] ?? 'Lecture ${index + 1}',
                            style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.85),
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
                                  hasVideo
                                      ? Icons.check_circle_rounded
                                      : Icons.cloud_off_rounded,
                                  size: 12,
                                  color: hasVideo
                                      ? Colors.green.shade400
                                      : Colors.red.shade300),
                              const SizedBox(width: 4),
                              Text(
                                  hasVideo
                                      ? 'Video available'
                                      : 'No video uploaded',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: hasVideo
                                          ? Colors.green.shade400
                                          : Colors.red.shade300)),
                            ],
                          ),
                        ],
                      ),
                    ),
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