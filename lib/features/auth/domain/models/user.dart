class User {
  final int id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final bool isActive;

  const User({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phone_number'] as String?,
      isActive: json['is_active'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'phone_number': phoneNumber,
      'is_active': isActive,
    };
  }
}
