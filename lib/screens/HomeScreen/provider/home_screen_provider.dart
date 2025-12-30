import 'package:flutter/cupertino.dart';

import '../../../services/api_sevice.dart';
import '../model/user_model.dart';

enum UserState { loading, success, error, empty }

class HomeScreenProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  UserState state = UserState.loading;
  List<User> users = [];
  String errorMessage = '';

  Future<void> fetchUsers() async {
    state = UserState.loading;
    notifyListeners();

    try {
      users = await _apiService.fetchUsers();
      state = users.isEmpty ? UserState.empty : UserState.success;
    } catch (e) {
      errorMessage = e.toString();
      state = UserState.error;
    }

    notifyListeners();
  }
}