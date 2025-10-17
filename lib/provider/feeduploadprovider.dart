
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:novvindusashfackproject/model/feeduploadmodel.dart';

class FeedUploadProvider with ChangeNotifier {
  bool isUploading = false;
  double uploadProgress = 0.0;

  Future<void> uploadFeed({
    required File videoFile,
    required File imageFile,
    required String desc,
    required List<int> categories,
    required String token,
    required BuildContext context,
  }) async {
    try {
      isUploading = true;
      uploadProgress = 0.0;
      notifyListeners();

      var url = Uri.parse("https://frijo.noviindus.in/api/my_feed");
      var request = http.MultipartRequest('POST', url);

      
      request.headers['Authorization'] = 'Bearer $token';

      request.fields['desc'] = desc;
      request.fields['category'] = jsonEncode(categories);

      request.files.add(await http.MultipartFile.fromPath('video', videoFile.path));
      request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    
      var streamedResponse = await request.send();

     
      streamedResponse.stream.transform(utf8.decoder).listen((value) {
        uploadProgress = 1.0; 
        notifyListeners();
      });

      var response = await http.Response.fromStream(streamedResponse);
      print("Feed upload response: ${response.body}");

      // Decode using your model
      final feedResponse = feeeduploadModel.fromJson(json.decode(response.body));

      if (feedResponse.status == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(feedResponse.message ?? "Feed added successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(feedResponse.message ?? "Upload failed")),
        );
      }
    } catch (e) {
      print("Feed upload error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    isUploading = false;
    uploadProgress = 0.0;
    notifyListeners();
  }
}
