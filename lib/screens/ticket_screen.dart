import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/user_data.dart';
import '../widgets/background_with_patterns.dart';
import '../widgets/ticket_widgets/congratulations_text.dart';
import '../widgets/ticket_widgets/email_confirmation_text.dart';
import '../widgets/ticket_widgets/ticket_card.dart';
import '../widgets/ticket_widgets/back_button.dart' as ticket_back_button;

class TicketScreen extends StatelessWidget {
  final UserData userData;

  const TicketScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const BackgroundWithPatterns(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Header with logo
                  SvgPicture.asset('assets/images/logo-full.svg', height: 25),
                  const SizedBox(height: 40),
                  
                  // Congratulations text
                  CongratulationsText(
                    firstName: userData.fullName.split(' ').first,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Email confirmation text
                  EmailConfirmationText(email: userData.email),
                  
                  const SizedBox(height: 40),
                  
                  // Ticket Card
                  TicketCard(userData: userData),
                  
                  const SizedBox(height: 40),
                  
                  // Back button
                  const ticket_back_button.BackButton(),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
