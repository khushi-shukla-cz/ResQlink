import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';
import 'package:sizer/sizer.dart';
import '../core/app_export.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String assetPath;
  final String title;
  final String description;

  const VideoPlayerWidget({
    super.key,
    required this.assetPath,
    required this.title,
    required this.description,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _showControls = true;
  bool _hasError = false;
  String _errorMessage = '';

  // Responsive breakpoints
  bool get _isMobile => MediaQuery.of(context).size.width < 600;
  bool get _isTablet => MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1200;
  bool get _isDesktop => MediaQuery.of(context).size.width >= 1200;

  // Responsive dimensions
  double get _responsivePadding {
    if (_isMobile) return 4.w;
    if (_isTablet) return 3.w;
    return 2.w;
  }

  double get _responsiveIconSize {
    if (_isMobile) return 6.w;
    if (_isTablet) return 4.w;
    return 3.w;
  }

  double get _responsivePlayButtonSize {
    if (_isMobile) return 15.w;
    if (_isTablet) return 12.w;
    return 10.w;
  }

  double get _responsiveControlButtonSize {
    if (_isMobile) return 10.w;
    if (_isTablet) return 8.w;
    return 6.w;
  }

  double get _responsiveFontSize {
    if (_isMobile) return 12.sp;
    if (_isTablet) return 10.sp;
    return 8.sp;
  }

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    try {
      // Create controller for asset video with cross-platform support
      if (kIsWeb) {
        // For web, we need to handle videos differently
        // WebM files work on web browsers
        _controller = VideoPlayerController.asset(widget.assetPath);
      } else {
        // For mobile platforms
        _controller = VideoPlayerController.asset(widget.assetPath);
      }
      
      // Initialize the controller
      await _controller!.initialize();
      
      if (mounted) {
        setState(() {
          _isInitialized = true;
          _hasError = false;
        });
      }

      // Add listener for play/pause state changes
      _controller!.addListener(() {
        if (mounted) {
          setState(() {
            _isPlaying = _controller!.value.isPlaying;
          });
        }
      });

    } catch (e) {
      print('Error initializing video player: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = kIsWeb 
              ? 'Unable to load video on web. Video format may not be supported.'
              : 'Unable to load video: ${e.toString()}';
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _playPause() {
    if (_controller != null && _isInitialized) {
      if (_isPlaying) {
        _controller!.pause();
      } else {
        _controller!.play();
      }
    }
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
    
    // Auto-hide controls after 3 seconds
    if (_showControls) {
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted && _isPlaying) {
          setState(() {
            _showControls = false;
          });
        }
      });
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    
    // Responsive modal height - account for keyboard and safe areas
    final modalHeight = screenHeight - keyboardHeight - MediaQuery.of(context).padding.top;
    final maxModalHeight = modalHeight * 0.9; // 90% of available height
    
    return Container(
      height: maxModalHeight,
      constraints: BoxConstraints(
        maxHeight: maxModalHeight,
        minHeight: _isMobile ? screenHeight * 0.5 : screenHeight * 0.6,
      ),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header with flexible sizing
            _buildResponsiveHeader(),
            
            // Video Player - takes remaining space
            Expanded(
              child: _buildResponsiveVideoSection(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveHeader() {
    return Container(
      padding: EdgeInsets.all(_responsivePadding),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.05),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: _isMobile ? 12.w : 8.w,
            height: 4,
            margin: EdgeInsets.only(bottom: _responsivePadding),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          
          // Header content
          Row(
            children: [
              // Icon container
              Container(
                padding: EdgeInsets.all(_responsivePadding * 0.75),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.red.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  Icons.play_circle_filled,
                  color: Colors.red,
                  size: _responsiveIconSize,
                ),
              ),
              
              SizedBox(width: _responsivePadding),
              
              // Text content - flexible to prevent overflow
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.title,
                      style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: _isMobile ? 16.sp : _isTablet ? 14.sp : 12.sp,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      'First Aid Video Guide',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: _isMobile ? 12.sp : _isTablet ? 10.sp : 8.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveVideoSection() {
    return Padding(
      padding: EdgeInsets.all(_responsivePadding),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate available space
          final availableHeight = constraints.maxHeight;
          final availableWidth = constraints.maxWidth;
          
          // Reserve space for description (reduced to prevent overflow)
          final descriptionHeight = _isMobile ? 80.0 : 70.0;
          final videoHeight = availableHeight - descriptionHeight - (_responsivePadding * 2);
          
          return Column(
            children: [
              // Video Player Container with constrained height
              Container(
                height: videoHeight.clamp(150.0, availableHeight * 0.75),
                width: availableWidth,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _buildVideoPlayer(),
                ),
              ),

              SizedBox(height: _responsivePadding),

              // Description with flexible height (reduced content)
              Expanded(
                child: SingleChildScrollView(
                  child: _buildResponsiveDescription(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildResponsiveDescription() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(_responsivePadding),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: AppTheme.lightTheme.primaryColor,
                size: _responsiveIconSize * 0.8,
              ),
              SizedBox(width: _responsivePadding * 0.5),
              Expanded(
                child: Text(
                  'About This Video',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.lightTheme.primaryColor,
                    fontSize: _isMobile ? 14.sp : _isTablet ? 12.sp : 10.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: _responsivePadding * 0.5),
          Text(
            widget.description,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              height: 1.4,
              fontSize: _isMobile ? 12.sp : _isTablet ? 10.sp : 8.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (_hasError) {
      return _buildErrorState();
    }

    if (!_isInitialized) {
      return _buildLoadingState();
    }

    return GestureDetector(
      onTap: _toggleControls,
      child: Stack(
        children: [
          // Video Player with responsive rendering
          Positioned.fill(
            child: _buildResponsiveVideoPlayer(),
          ),

          // Controls Overlay
          if (_showControls) _buildResponsiveControls(),
        ],
      ),
    );
  }

  Widget _buildResponsiveVideoPlayer() {
    if (kIsWeb) {
      // Web: Use FittedBox for responsive scaling
      return Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: _controller!.value.size.width,
            height: _controller!.value.size.height,
            child: VideoPlayer(_controller!),
          ),
        ),
      );
    } else {
      // Mobile/Tablet: Use AspectRatio with proper constraints
      return Center(
        child: AspectRatio(
          aspectRatio: _controller!.value.aspectRatio,
          child: VideoPlayer(_controller!),
        ),
      );
    }
  }

  Widget _buildResponsiveControls() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.3),
              Colors.transparent,
              Colors.transparent,
              Colors.black.withValues(alpha: 0.4),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Column(
          children: [
            // Top controls (close button)
            Padding(
              padding: EdgeInsets.all(_responsivePadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: _responsiveControlButtonSize,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Center controls (play/pause/forward/backward)
            Expanded(
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Backward 10s button
                    _buildControlButton(
                      icon: Icons.replay_10,
                      onTap: () => _seekBackward(),
                    ),
                    
                    SizedBox(width: _responsivePadding * 2),
                    
                    // Play/Pause button (smaller size)
                    _buildPlayPauseButton(),
                    
                    SizedBox(width: _responsivePadding * 2),
                    
                    // Forward 10s button
                    _buildControlButton(
                      icon: Icons.forward_10,
                      onTap: () => _seekForward(),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom controls (progress bar)
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(_responsivePadding * 0.8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: _responsiveControlButtonSize,
        ),
      ),
    );
  }

  Widget _buildPlayPauseButton() {
    return GestureDetector(
      onTap: _playPause,
      child: Container(
        padding: EdgeInsets.all(_responsivePadding * 1.2),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: Icon(
          _isPlaying ? Icons.pause : Icons.play_arrow,
          color: Colors.white,
          size: _responsivePlayButtonSize,
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Container(
      padding: EdgeInsets.all(_responsivePadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Progress indicator
          VideoProgressIndicator(
            _controller!,
            allowScrubbing: true,
            colors: VideoProgressColors(
              playedColor: Colors.red,
              bufferedColor: Colors.grey.withValues(alpha: 0.4),
              backgroundColor: Colors.grey.withValues(alpha: 0.2),
            ),
          ),
          
          SizedBox(height: _responsivePadding * 0.5),
          
          // Time display
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: _responsivePadding * 0.8,
                  vertical: _responsivePadding * 0.3,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _formatDuration(_controller!.value.position),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: _responsiveFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: _responsivePadding * 0.8,
                  vertical: _responsivePadding * 0.3,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _formatDuration(_controller!.value.duration),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: _responsiveFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _seekForward() {
    if (_controller != null && _isInitialized) {
      final currentPosition = _controller!.value.position;
      final newPosition = currentPosition + Duration(seconds: 10);
      final maxPosition = _controller!.value.duration;
      
      if (newPosition < maxPosition) {
        _controller!.seekTo(newPosition);
      } else {
        _controller!.seekTo(maxPosition);
      }
    }
  }

  void _seekBackward() {
    if (_controller != null && _isInitialized) {
      final currentPosition = _controller!.value.position;
      final newPosition = currentPosition - Duration(seconds: 10);
      
      if (newPosition > Duration.zero) {
        _controller!.seekTo(newPosition);
      } else {
        _controller!.seekTo(Duration.zero);
      }
    }
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(_responsivePadding * 2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red,
              size: _responsivePlayButtonSize,
            ),
            SizedBox(height: _responsivePadding),
            Text(
              'Video Loading Error',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: _isMobile ? 18.sp : _isTablet ? 16.sp : 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: _responsivePadding * 0.5),
            Text(
              _errorMessage,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
                fontSize: _responsiveFontSize,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: _responsivePadding),
            ElevatedButton(
              onPressed: _initializeVideoPlayer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: _responsivePadding * 2,
                  vertical: _responsivePadding,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Retry',
                style: TextStyle(
                  fontSize: _responsiveFontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: _responsivePlayButtonSize * 0.8,
            height: _responsivePlayButtonSize * 0.8,
            child: CircularProgressIndicator(
              color: Colors.red,
              strokeWidth: _isMobile ? 4 : 3,
            ),
          ),
          SizedBox(height: _responsivePadding),
          Text(
            'Loading Video...',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: _isMobile ? 16.sp : _isTablet ? 14.sp : 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}