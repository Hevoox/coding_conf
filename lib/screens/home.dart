import 'package:flutter/material.dart';
import '../widgets/background_with_patterns.dart';
import '../widgets/common_widgets.dart';
import '../widgets/form_components.dart';
import '../viewmodels/home_viewmodel.dart';
import '../screens/ticket_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel();
  }

  void _validateAndSubmit() {
    if (_viewModel.validateForm()) {
      // All data is valid - navigate to ticket screen
      final userData = _viewModel.getUserData();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => TicketScreen(userData: userData),
        ),
      );
    } else {
      // There are validation errors
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundWithPatterns(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _viewModel.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    const HeaderSection(),
                    const SizedBox(height: 40),
                    const UploadAvatarSection(),
                    const SizedBox(height: 30),
                    FormFieldsSection(
                      nameController: _viewModel.nameController,
                      emailController: _viewModel.emailController,
                      githubController: _viewModel.githubController,
                    ),
                    const SizedBox(height: 40),
                    SubmitButton(onPressed: _validateAndSubmit),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
