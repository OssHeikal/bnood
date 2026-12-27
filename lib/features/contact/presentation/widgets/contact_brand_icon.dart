import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ContactBrand { email, whatsapp, facebook, instagram, linkedin }

class ContactBrandIcon extends StatelessWidget {
  const ContactBrandIcon({super.key, required this.brand, this.size = 22});

  final ContactBrand brand;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      _svgFor(brand),
      width: size,
      height: size,
    );
  }

  static String _svgFor(ContactBrand brand) {
    return switch (brand) {
      ContactBrand.email =>
        '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path fill="#0D9B8A" d="M20 4H4a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2Zm0 2v.35l-8 5.2-8-5.2V6Zm0 12H4V8.65l8 5.2 8-5.2V18Z"/></svg>',
      ContactBrand.whatsapp =>
        '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path fill="#25D366" d="M12.04 2C6.58 2 2.22 6.36 2.22 11.83c0 2.06.64 3.97 1.73 5.54L2 22l4.77-1.25a9.8 9.8 0 0 0 5.27 1.53h.01c5.46 0 9.82-4.36 9.82-9.83C21.86 6.36 17.5 2 12.04 2Zm4.9 13.95c-.21.6-1.22 1.14-1.68 1.22-.43.07-.99.11-1.6-.1-.37-.14-.85-.33-1.47-.65-2.59-1.13-4.27-3.75-4.4-3.93-.13-.18-1.05-1.4-1.05-2.67 0-1.27.66-1.89.89-2.15.23-.26.5-.33.67-.33.17 0 .33 0 .48.01.15.01.36-.06.56.43.21.5.71 1.74.77 1.87.06.13.1.28.02.45-.08.17-.12.27-.24.42-.12.15-.25.34-.36.45-.12.12-.25.25-.11.49.14.24.61 1.01 1.31 1.63.9.8 1.65 1.05 1.89 1.17.24.12.38.1.52-.06.14-.16.6-.7.76-.94.16-.24.32-.2.54-.12.22.08 1.41.67 1.65.79.24.12.4.18.46.28.06.1.06.58-.15 1.18Z"/></svg>',
      ContactBrand.facebook =>
        '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path fill="#1877F2" d="M24 12.07C24 5.41 18.63 0 12 0S0 5.41 0 12.07c0 6.02 4.39 11.02 10.13 11.93v-8.44H7.08v-3.49h3.05V9.41c0-3.02 1.79-4.69 4.53-4.69 1.31 0 2.68.23 2.68.23v2.96h-1.51c-1.49 0-1.95.93-1.95 1.88v2.26h3.32l-.53 3.49h-2.79v8.44C19.61 23.09 24 18.09 24 12.07Z"/></svg>',
      ContactBrand.instagram =>
        '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="ig" x1="0%" y1="100%" x2="100%" y2="0%"><stop offset="0%" stop-color="#FD5949"/><stop offset="50%" stop-color="#D6249F"/><stop offset="100%" stop-color="#285AEB"/></linearGradient></defs><path fill="url(#ig)" d="M7 2h10a5 5 0 0 1 5 5v10a5 5 0 0 1-5 5H7a5 5 0 0 1-5-5V7a5 5 0 0 1 5-5Zm10 2H7a3 3 0 0 0-3 3v10a3 3 0 0 0 3 3h10a3 3 0 0 0 3-3V7a3 3 0 0 0-3-3Zm-5 3.5A5.5 5.5 0 1 1 6.5 13 5.51 5.51 0 0 1 12 7.5Zm0 2A3.5 3.5 0 1 0 15.5 13 3.5 3.5 0 0 0 12 9.5ZM17.75 6.25a1.25 1.25 0 1 1-1.25 1.25 1.25 1.25 0 0 1 1.25-1.25Z"/></svg>',
      ContactBrand.linkedin =>
        '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path fill="#0A66C2" d="M20.45 20.45h-3.56v-5.57c0-1.33-.03-3.04-1.85-3.04-1.86 0-2.14 1.45-2.14 2.95v5.66H9.34V9h3.42v1.56h.05c.48-.9 1.64-1.85 3.38-1.85 3.61 0 4.28 2.38 4.28 5.47v6.27ZM5.34 7.43a2.07 2.07 0 1 1 0-4.13 2.07 2.07 0 0 1 0 4.13ZM7.12 20.45H3.55V9h3.57v11.45Z"/></svg>',
    };
  }
}