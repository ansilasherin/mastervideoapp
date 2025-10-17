import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:novvindusashfackproject/model/catmodel.dart';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:novvindusashfackproject/model/catmodel.dart' as catModel;

class CatProvider with ChangeNotifier {
  List<catModel.Category>? categories;
  bool isLoading = false;

  Future<void> fetchCategories() async {
    isLoading = true;
    notifyListeners();

    final url = Uri.parse("https://frijo.noviindus.in/api/category_list");
    try {
      final response = await http.get(url);
      if (response.statusCode == 200 || response.statusCode == 202) {
        final data = json.decode(response.body);
        catModel.CatlistModel catList = catModel.CatlistModel.fromJson(data);
        categories = catList.categories;
      }
    } catch (e) {
      print("Category fetch error: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}
