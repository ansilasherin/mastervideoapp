import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:novvindusashfackproject/model/feeemodle.dart';
import 'package:video_player/video_player.dart';

class FeedItem extends StatefulWidget {
  final Results feed;
  final bool isPlaying;
  final VoidCallback onPlay;

  const FeedItem(
      {super.key,
      required this.feed,
      required this.isPlaying,
      required this.onPlay});

  @override
  State<FeedItem> createState() => _FeedItemState();
}

class _FeedItemState extends State<FeedItem> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    if (widget.isPlaying) _initializePlayer();
  }

  void _initializePlayer() {
    _videoController = VideoPlayerController.network(widget.feed.video!);
    _chewieController = ChewieController(
      videoPlayerController: _videoController!,
      autoPlay: true,
      looping: false,
      aspectRatio: _videoController!.value.aspectRatio,
      showControls: true,
    );
    setState(() {});
  }

  @override
  void didUpdateWidget(covariant FeedItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && _chewieController == null) _initializePlayer();
    if (!widget.isPlaying && _chewieController != null) {
      _chewieController!.pause();
      _chewieController!.dispose();
      _videoController!.dispose();
      _chewieController = null;
      _videoController = null;
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Column(
        children: [
          widget.isPlaying && _chewieController != null
              ? AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: Chewie(controller: _chewieController!),
                )
              : Stack(
                  children: [
                    Image.network(
                      widget.feed.image!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 200,
                    ),
                    Positioned.fill(
                      child: Center(
                        child: IconButton(
                          icon: const Icon(
                            Icons.play_circle_fill,
                            size: 50,
                            color: Colors.white,
                          ),
                          onPressed: widget.onPlay,
                        ),
                      ),
                    )
                  ],
                ),
          ListTile(
            leading: widget.feed.user?.image != null
                ? CircleAvatar(
                    backgroundImage: NetworkImage(widget.feed.user!.image!),
                  )
                : null,
            title: Text(widget.feed.user?.name ?? ""),
            subtitle: Text(widget.feed.description ?? ""),
          ),
        ],
      ),
    );
  }
}
