import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:novvindusashfackproject/provider/feeduploadprovider.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class AddFeedScreen extends StatefulWidget {
  const AddFeedScreen({Key? key}) : super(key: key);

  @override
  State<AddFeedScreen> createState() => _AddFeedScreenState();
}

class _AddFeedScreenState extends State<AddFeedScreen> {
  final TextEditingController _descController = TextEditingController();
  File? _videoFile;
  File? _imageFile;
  List<int> _selectedCategories = [];
  VideoPlayerController? _videoController;
  final picker = ImagePicker();

  Future<void> pickVideo() async {
    final picked = await picker.pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      if (!picked.path.endsWith(".mp4")) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Only MP4 videos allowed")));
        return;
      }

      setState(() {
        _videoFile = File(picked.path);
        _videoController = VideoPlayerController.file(_videoFile!)
          ..initialize().then((_) => setState(() {}));
      });
    }
  }

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _imageFile = File(picked.path));
    }
  }

  void submitFeed() {
    if (_videoFile == null ||
        _imageFile == null ||
        _descController.text.isEmpty ||
        _selectedCategories.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("All fields are required")));
      return;
    }

    final feedProvider = Provider.of<FeedUploadProvider>(context, listen: false);
    feedProvider.uploadFeed(
      videoFile: _videoFile!,
      imageFile: _imageFile!,
      desc: _descController.text,
      categories: _selectedCategories,
      token: "YOUR_ACCESS_TOKEN", // replace with actual token
      context: context,
    );
  }

  @override
  Widget build(BuildContext context) {
    final feedProvider = Provider.of<FeedUploadProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Feed")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                  onPressed: pickVideo,
                  icon: const Icon(Icons.video_library),
                  label: const Text("Pick Video")),
              if (_videoController != null && _videoController!.value.isInitialized)
                AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: VideoPlayer(_videoController!),
                ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                  onPressed: pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("Pick Thumbnail")),
              if (_imageFile != null)
                Image.file(_imageFile!, width: 100, height: 100, fit: BoxFit.cover),
              const SizedBox(height: 10),

              Wrap(
                spacing: 8,
                children: List.generate(5, (index) {
                  int catId = 20 + index;
                  return ChoiceChip(
                    label: Text("Category $catId"),
                    selected: _selectedCategories.contains(catId),
                    onSelected: (selected) {
                      setState(() {
                        selected
                            ? _selectedCategories.add(catId)
                            : _selectedCategories.remove(catId);
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 20),

              feedProvider.isUploading
                  ? Column(
                      children: [
                        const Text("Uploading..."),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(value: feedProvider.uploadProgress),
                      ],
                    )
                  : ElevatedButton(
                      onPressed: submitFeed,
                      child: const Text("Upload Feed"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
