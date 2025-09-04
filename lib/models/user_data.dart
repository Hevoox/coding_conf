class UserData {
  final String fullName;
  final String email;
  final String githubUsername;
  final String? avatarPath;

  UserData({
    required this.fullName,
    required this.email,
    required this.githubUsername,
    this.avatarPath,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'githubUsername': githubUsername,
      'avatarPath': avatarPath,
    };
  }

  // Create from JSON
  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      githubUsername: json['githubUsername'] ?? '',
      avatarPath: json['avatarPath'],
    );
  }

  // Copy with method for immutability
  UserData copyWith({
    String? fullName,
    String? email,
    String? githubUsername,
    String? avatarPath,
  }) {
    return UserData(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      githubUsername: githubUsername ?? this.githubUsername,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }

  @override
  String toString() {
    return 'UserData(fullName: $fullName, email: $email, githubUsername: $githubUsername, avatarPath: $avatarPath)';
  }
}
