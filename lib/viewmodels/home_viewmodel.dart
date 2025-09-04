import 'package:flutter/material.dart';
import '../models/user_data.dart';

class HomeViewModel extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController githubController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? _avatarPath;
  bool _isLoading = false;

  String? get avatarPath => _avatarPath;
  bool get isLoading => _isLoading;

  void setAvatarPath(String? path) {
    _avatarPath = path;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  UserData getUserData() {
    return UserData(
      fullName: nameController.text.trim(),
      email: emailController.text.trim(),
      githubUsername: githubController.text.trim(),
      avatarPath: _avatarPath,
    );
  }

  bool validateForm() {
    return formKey.currentState?.validate() ?? false;
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    githubController.clear();
    _avatarPath = null;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    githubController.dispose();
    super.dispose();
  }
}
