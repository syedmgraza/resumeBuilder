import 'package:resume_builder/model/project.dart';

class UserModel {
  final String name;
  final String phone;
  final String email;
  final String twitter;
  final String address;
  final String summary;
  final List<String> skills;
  final List<Project> projects;

  UserModel({
    required this.name,
    required this.phone,
    required this.email,
    required this.twitter,
    required this.address,
    required this.summary,
    required this.skills,
    required this.projects,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      twitter: json['twitter'] ?? '',
      address: json['address'] ?? '',
      summary: json['summary'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      projects: (json['projects'] as List<dynamic>? ?? [])
          .map((e) => Project.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'twitter': twitter,
      'address': address,
      'summary': summary,
      'skills': skills,
      'projects': projects.map((e) => e.toJson()).toList(),
    };
  }
}