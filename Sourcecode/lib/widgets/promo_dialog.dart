import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../data/restaurant.dart';
import '../theme/app_theme.dart';

class PromoDialog extends StatefulWidget {
  const PromoDialog({super.key});

  @override
  State<PromoDialog> createState() => _PromoDialogState();
}

class _PromoDialogState extends State<PromoDialog> {
  final _video = VideoPlayerController.asset(Restaurant.promo);
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      await _video.initialize();
      if (!mounted) return;
      await _video.setVolume(0);
      if (mounted) await _video.play();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    _video.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Expanded(child: Text('Video promosi', style: Styles.bold)),
                  IconButton(
                    tooltip: 'Tutup video',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              ValueListenableBuilder<VideoPlayerValue>(
                valueListenable: _video,
                builder: (context, value, _) {
                  if (_failed || value.hasError) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Video tidak dapat diputar di perangkat ini.'),
                    );
                  }
                  if (!value.isInitialized) {
                    return const Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    );
                  }
                  return Column(
                    children: [
                      AspectRatio(
                        aspectRatio: value.aspectRatio,
                        child: VideoPlayer(_video),
                      ),
                      Row(
                        children: [
                          IconButton(
                            tooltip: value.isPlaying ? 'Jeda' : 'Putar',
                            onPressed: () async {
                              if (value.isPlaying) {
                                await _video.pause();
                              } else {
                                if (value.position >= value.duration) {
                                  await _video.seekTo(Duration.zero);
                                }
                                if (mounted) await _video.play();
                              }
                            },
                            icon: Icon(value.isPlaying ? Icons.pause : Icons.play_arrow),
                          ),
                          Expanded(
                            child: VideoProgressIndicator(
                              _video,
                              allowScrubbing: true,
                              colors: const VideoProgressColors(playedColor: Palette.red),
                            ),
                          ),
                          IconButton(
                            tooltip: value.volume == 0 ? 'Aktifkan suara' : 'Bisukan',
                            onPressed: () => _video.setVolume(value.volume == 0 ? 1 : 0),
                            icon: Icon(value.volume == 0 ? Icons.volume_off : Icons.volume_up),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
