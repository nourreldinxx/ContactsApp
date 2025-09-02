class Contact {
  final String name;
  final String email;
  final String phone;
  final String image;

  Contact({
    required this.name,
    required this.email,
    required this.phone,
    required this.image,
  });

  Contact copyWith({
    String? name,
    String? email,
    String? phone,
    String? image,
  }) {
    return Contact(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      image: image ?? this.image,
    );
  }
}