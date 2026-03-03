class AuthUser {
  final String id;
  final String name;
  final String email;
  final String token;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    // Support multiple common API response shapes
    final data = json['data'] ?? json['admin'] ?? json['user'] ?? json;
    return AuthUser(
      id: data['_id']?.toString() ?? data['id']?.toString() ?? '',
      name: data['name']?.toString() ?? data['username']?.toString() ?? 'Admin',
      email: data['email']?.toString() ?? '',
      token: json['token']?.toString() ??
          json['accessToken']?.toString() ??
          data['token']?.toString() ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'token': token,
    };
  }
}
