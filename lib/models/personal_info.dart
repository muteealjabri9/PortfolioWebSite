class SocialLink {
  final String name;
  final String url;
  final String icon;

  const SocialLink({
    required this.name,
    required this.url,
    required this.icon,
  });

  factory SocialLink.fromJson(Map<String, dynamic> json) {
    return SocialLink(
      name: json['name'] as String? ?? '',
      url: json['url'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
    );
  }
}

class PersonalInfo {
  final String name;
  final String tagline;
  final String about;
  final String profileImage;
  final String cvUrl;
  final String email;
  final String phone;
  final String address;
  final String city;
  final String state;
  final String zip;
  final String country;
  final List<SocialLink> socialMedia;

  const PersonalInfo({
    required this.name,
    required this.tagline,
    required this.about,
    required this.profileImage,
    required this.cvUrl,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.state,
    required this.zip,
    required this.country,
    required this.socialMedia,
  });

  factory PersonalInfo.fromJson(Map<String, dynamic> json) {
    final socialList = json['social_media'] as List<dynamic>?;
    return PersonalInfo(
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      about: json['about'] as String? ?? '',
      profileImage: json['profile_image'] as String? ?? '',
      cvUrl: json['cv_url'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      address: json['address'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      zip: json['zip'] as String? ?? '',
      country: json['country'] as String? ?? '',
      socialMedia: socialList
              ?.map((e) => SocialLink.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
