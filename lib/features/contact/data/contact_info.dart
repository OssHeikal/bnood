class ContactInfo {
  const ContactInfo({
    required this.email,
    this.whatsappPhone,
    this.whatsappUrl,
    this.social = const {},
  });

  final String email;
  final String? whatsappPhone;
  final String? whatsappUrl;
  final Map<String, String> social;

  static const defaults = ContactInfo(
    email: 'info@bnoodapp.com',
    whatsappPhone: '201017012324',
    whatsappUrl: 'https://wa.me/201017012324',
    social: {
      'facebook':
          'https://www.facebook.com/share/1EBoAYNuLB/?mibextid=wwXIfr',
      'instagram': 'https://www.instagram.com/bnood.app',
      'linkedin': 'https://www.linkedin.com/company/bnood-app/',
    },
  );

  factory ContactInfo.fromDataJson(Map<String, dynamic>? json) {
    if (json == null) return defaults;
    final rawSocial = json['social'];
    final social = <String, String>{};
    if (rawSocial is Map) {
      for (final entry in rawSocial.entries) {
        final value = entry.value?.toString().trim() ?? '';
        if (value.isNotEmpty) {
          social[entry.key.toString()] = value;
        }
      }
    }
    final email = json['email']?.toString().trim();
    final whatsappPhone = json['whatsapp_phone']?.toString().trim();
    final whatsappUrl = json['whatsapp_url']?.toString().trim();

    return ContactInfo(
      email: email?.isNotEmpty == true ? email! : defaults.email,
      whatsappPhone: whatsappPhone?.isNotEmpty == true
          ? whatsappPhone
          : defaults.whatsappPhone,
      whatsappUrl: whatsappUrl?.isNotEmpty == true
          ? whatsappUrl
          : defaults.whatsappUrl,
      social: social.isEmpty ? defaults.social : social,
    );
  }

  String? socialUrl(String key) {
    final value = social[key]?.trim();
    if (value == null || value.isEmpty) {
      return defaults.social[key];
    }
    return value;
  }
}