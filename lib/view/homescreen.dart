import 'package:flutter/material.dart';
import 'package:novvindusashfackproject/provider/catproo.dart';
import 'package:novvindusashfackproject/widget/feeditem.dart';
import 'package:novvindusashfackproject/provider/feedprovider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<CatProvider>(context, listen: false).fetchCategories();
    Provider.of<FeedProvider>(context, listen: false).fetchFeeds();
  }

  @override
  Widget build(BuildContext context) {
    final catProvider = Provider.of<CatProvider>(context);
    final feedProvider = Provider.of<FeedProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Column(
        children: [
          // Horizontal Category List
          SizedBox(
            height: 100,
            child: catProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : catProvider.categories != null &&
                  catProvider.categories!.isNotEmpty
                    ? ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: catProvider.categories!.length,
                        itemBuilder: (context, index) {
                          final cat = catProvider.categories![index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Column(
                              children: [
                                // ClipRRect(
                                //   borderRadius: BorderRadius.circular(30),
                                //   child: Image.network(
                                //     "https://flutter-amr.noviindus.in${cat.!}",
                                //     width: 60,
                                //     height: 60,
                                //     fit: BoxFit.cover,

                                    
                                //   ),
                                // ),
                                const SizedBox(height: 5),
                                Text(
                                  cat.title ?? "",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    : const Center(child: Text("No categories found")),
          ),
          const Divider(),

          // Feed List
          Expanded(
            child: feedProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: feedProvider.feeds.length,
                    itemBuilder: (context, index) {
                      final feed = feedProvider.feeds[index];
                      final isPlaying = feedProvider.currentlyPlayingIndex == index;

                      return FeedItem(
                        feed: feed,
                        isPlaying: isPlaying,
                        onPlay: () => feedProvider.setCurrentlyPlaying(index),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
