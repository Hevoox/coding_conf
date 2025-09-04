import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../models/user_data.dart';

class TicketCard extends StatelessWidget {
  final UserData userData;

  const TicketCard({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A2E),
            const Color(0xFF16213E),
            const Color(0xFF0F3460),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFF6B6B).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B6B).withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TicketHeader(),
          const SizedBox(height: 15),
          TicketDateLocation(),
          const SizedBox(height: 20),
          TicketUserInfo(userData: userData),
        ],
      ),
    );
  }
}

class TicketHeader extends StatelessWidget {
  const TicketHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/images/logo-full.svg',
          height: 20,
          colorFilter: const ColorFilter.mode(
            Color(0xFFFF6B6B),
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Coding Conf',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inconsolata',
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFFF6B6B).withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '#001',
            style: TextStyle(
              color: Color(0xFFFF6B6B),
              fontSize: 12,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inconsolata',
            ),
          ),
        ),
      ],
    );
  }
}

class TicketDateLocation extends StatelessWidget {
  const TicketDateLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Jan 31, 2025 / Austin, TX',
      style: TextStyle(
        color: Colors.white70,
        fontSize: 14,
        fontFamily: 'Inconsolata',
      ),
    );
  }
}

class TicketUserInfo extends StatelessWidget {
  final UserData userData;

  const TicketUserInfo({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UserAvatar(userData: userData),
        const SizedBox(width: 15),
        UserDetails(userData: userData),
      ],
    );
  }
}

class UserAvatar extends StatelessWidget {
  final UserData userData;

  const UserAvatar({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: const Color(0xFFFF6B6B).withOpacity(0.2),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFFFF6B6B),
          width: 2,
        ),
      ),
      child: userData.avatarPath != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(23),
              child: Image.network(
                userData.avatarPath!,
                fit: BoxFit.cover,
              ),
            )
          : const Icon(
              Icons.person,
              color: Color(0xFFFF6B6B),
              size: 25,
            ),
    );
  }
}

class UserDetails extends StatelessWidget {
  final UserData userData;

  const UserDetails({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            userData.fullName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'Inconsolata',
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              SvgPicture.asset(
                'assets/images/icon-github.svg',
                width: 14,
                height: 14,
                colorFilter: const ColorFilter.mode(
                  Colors.white70,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  '@${userData.githubUsername}',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontFamily: 'Inconsolata',
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
