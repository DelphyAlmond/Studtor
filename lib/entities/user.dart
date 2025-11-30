import '../enums/role.dart';

// [ * ] User within the business domain.
abstract class User { // kinda user base to tie to core identity
  final String id;

  final String nick;
  final String email;
  final String password;
  final String? profilePictureUrl;
  final List<Role> roles;

  User({
    required this.id,
    required this.nick,
    required this.email,
    required this.password,
    this.profilePictureUrl,
    required this.roles,
  });

  // Business logic methods relevant to ANY user in the domain:
  bool hasRole(Role role) => roles.contains(role);
  // [ ! ] Other generic user-related domain methods
  // No toJson() here; that's the data layer's responsibility (DTOs)
}