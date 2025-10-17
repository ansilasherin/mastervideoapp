// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class AuthProvider extends ChangeNotifier {
//   String? _accessToken;
//   String? _refreshToken;
//   String? _phoneNumber;
//   bool _isLoading = false;
//   String? _errorMessage;
//   bool _isAuthenticated = false;

//   String? get accessToken => _accessToken;
//   String? get refreshToken => _refreshToken;
//   String? get phoneNumber => _phoneNumber;
//   bool get isLoading => _isLoading;
//   String? get errorMessage => _errorMessage;
//   bool get isAuthenticated => _isAuthenticated;

//   Future<bool> verifyOtp(String countryCode, String phone) async {
//     _isLoading = true;
//     _errorMessage = null;
//     notifyListeners();

//     try {
//       final response = await http.post(
//         Uri.parse('https://frijo.noviindus.in/api/otp_verified'),
//         body: {
//           'country_code': countryCode,
//           'phone': phone,
//         },
//       );

//       print('Status Code: ${response.statusCode}');
//       print('Response Body: ${response.body}');

//       // Accept both 200 and 202 status codes
//       if (response.statusCode == 200 || response.statusCode == 202) {
//         final data = json.decode(response.body);
        
//         if (data['status'] == true) {
//           _accessToken = data['token']['access'];
//           _refreshToken = data['token']['refresh'];
//           _phoneNumber = data['phone'];
//           _isAuthenticated = true;
//           _isLoading = false;
//           notifyListeners();
//           return true;
//         } else {
//           _errorMessage = 'Authentication failed';
//           _isLoading = false;
//           notifyListeners();
//           return false;
//         }
//       } else {
//         _errorMessage = 'Server error: ${response.statusCode}';
//         _isLoading = false;
//         notifyListeners();
//         return false;
//       }
//     } catch (e) {
//       _errorMessage = 'Error: $e';
//       _isLoading = false;
//       notifyListeners();
//       return false;
//     }
//   }

//   void logout() {
//     _accessToken = null;
//     _refreshToken = null;
//     _phoneNumber = null;
//     _isAuthenticated = false;
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthProvider extends ChangeNotifier {
  String? _accessToken;
  String? _refreshToken;
  String? _phoneNumber;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  String? get accessToken => _accessToken;
  String? get refreshToken => _refreshToken;
  String? get phoneNumber => _phoneNumber;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> verifyOtp(String countryCode, String phone) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('https://frijo.noviindus.in/api/otp_verified'),
        body: {
          'country_code': countryCode,
          'phone': phone,
        },
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      // Accept both 200 and 202 status codes
      if (response.statusCode == 200 || response.statusCode == 202) {
        final data = json.decode(response.body);
        
        if (data['status'] == true) {
          _accessToken = data['token']['access'];
          _refreshToken = data['token']['refresh'];
          _phoneNumber = data['phone'];
          _isAuthenticated = true;
          _isLoading = false;
          notifyListeners();
          return true;
        } else {
          _errorMessage = 'Authentication failed';
          _isLoading = false;
          notifyListeners();
          return false;
        }
      } else {
        _errorMessage = 'Server error: ${response.statusCode}';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Error: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _accessToken = null;
    _refreshToken = null;
    _phoneNumber = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}

