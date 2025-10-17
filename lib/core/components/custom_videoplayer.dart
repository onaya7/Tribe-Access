import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:video_player/video_player.dart';

/// Stateful widget to fetch and then display video content.
class CustomVideoPlayer extends StatefulWidget {
  const CustomVideoPlayer({required this.videoUrl, required this.videoSourceType, super.key});
  final String videoUrl;
  final VideoSourceType videoSourceType;

  @override
  CustomVideoPlayerState createState() => CustomVideoPlayerState();
}

class CustomVideoPlayerState extends State<CustomVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _showInitialPlayButton = true;

  // Track the currently playing instance to pause when another starts.
  static CustomVideoPlayerState? _currentlyPlaying;

  void _setAsCurrentlyPlaying() {
    final prev = _currentlyPlaying;
    if (prev != null && prev != this) {
      // Pause the previously playing video
      prev._videoPlayerController.pause();
    }
    _currentlyPlaying = this;
  }

  // Re-show overlay when video ends and hide when it starts playing.
  void _handleVideoUpdate() {
    final v = _videoPlayerController.value;
    if (!v.isInitialized) return;

    if (v.isPlaying) {
      // Ensure only one plays at a time
      if (_currentlyPlaying != this) {
        _setAsCurrentlyPlaying();
      }
      // Hide overlay once playback starts (even if started from Chewie controls)
      if (_showInitialPlayButton && mounted) {
        setState(() => _showInitialPlayButton = false);
      }
      return;
    }

    // Show overlay when video has ended
    final isAtEnd = v.position >= (v.duration - const Duration(milliseconds: 150));
    if (isAtEnd && !_showInitialPlayButton) {
      if (mounted) {
        setState(() => _showInitialPlayButton = true);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    switch (widget.videoSourceType) {
      case VideoSourceType.network:
        _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
      case VideoSourceType.asset:
        _videoPlayerController = VideoPlayerController.asset(widget.videoUrl);
      case VideoSourceType.file:
        _videoPlayerController = VideoPlayerController.file(File(widget.videoUrl));
    }

    _videoPlayerController.initialize().then((_) {
      if (!mounted) return;
      setState(() {
        _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController,
          aspectRatio: _videoPlayerController.value.aspectRatio,
          cupertinoProgressColors: ChewieProgressColors(
            playedColor: AppColor.primary,
            handleColor: AppColor.primary,
            backgroundColor: AppColor.grey300,
          ),
          materialProgressColors: ChewieProgressColors(
            playedColor: AppColor.primary,
            handleColor: AppColor.primary,
            backgroundColor: AppColor.grey300,
          ),
          bufferingBuilder: (context) => const Center(
            child: SizedBox(
              width: 30,
              height: 30,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColor.primary),
              ),
            ),
          ),
        );
        // Ensure the play overlay is shown only on first load
        _showInitialPlayButton = true;
      });
      // Listen for end-of-playback and playing state changes
      _videoPlayerController.addListener(_handleVideoUpdate);
    });
  }

  @override
  void dispose() {
    _videoPlayerController.removeListener(_handleVideoUpdate);
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    if (_currentlyPlaying == this) {
      _currentlyPlaying = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _videoPlayerController.value.isInitialized
        ? AspectRatio(
            aspectRatio: _videoPlayerController.value.aspectRatio,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: _chewieController != null ? Chewie(controller: _chewieController!) : const SizedBox.shrink(),
                ),
                if (_showInitialPlayButton)
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Material(
                        color: Colors.black26,
                        child: InkWell(
                          onTap: () async {
                            final v = _videoPlayerController.value;
                            // If ended, restart from beginning
                            final ended = v.position >= (v.duration - const Duration(milliseconds: 150));
                            if (ended) {
                              await _videoPlayerController.seekTo(Duration.zero);
                            }
                            await _videoPlayerController.play();
                            // Mark this as the active player and pause others
                            _setAsCurrentlyPlaying();
                            setState(() {
                              _showInitialPlayButton = false;
                            });
                          },
                          child: Center(
                            child: Container(
                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                              padding: const EdgeInsets.all(14),
                              child: const Icon(Icons.play_arrow, size: 30, color: AppColor.primary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          )
        : const ErrorShimmer();
  }
}

enum VideoSourceType { network, asset, file }

class ErrorShimmer extends StatelessWidget {
  const ErrorShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: AppColor.grey300),
        height: 200,
      ),
    );
  }
}
