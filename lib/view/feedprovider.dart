
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:novvindusashfackproject/model/feeemodle.dart';

class FeedProvider with ChangeNotifier {
  List<Results> feeds = [];
  bool isLoading = false;
  int? currentlyPlayingIndex;

  Future<void> fetchFeeds() async {
    isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://frijo.noviindus.in/api/home"); 
    try {
      final response = await http.get(url);
      if (response.statusCode == 200 || response.statusCode == 202) {
        final data = json.decode(response.body);
        if (data['results'] != null) {
          feeds = List<Results>.from(
              data['results'].map((x) => Results.fromJson(x)));
        }
      }
    } catch (e) {
      print("Feed fetch error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  void setCurrentlyPlaying(int index) {
    currentlyPlayingIndex = index;
    notifyListeners();
  }
}
