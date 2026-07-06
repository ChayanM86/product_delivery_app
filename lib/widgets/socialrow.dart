import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/logos.dart';

class SocialRow extends StatelessWidget {
  final VoidCallback? onFacebookTap;
  final VoidCallback? onGoogleTap;
  final VoidCallback? onAppleTap;

  const SocialRow({
    super.key,
    this.onFacebookTap,
    this.onGoogleTap,
    this.onAppleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SocialButton(
          icon: Icons.facebook,
          iconColor: const Color(0xff1877F2),
          onTap: onFacebookTap,
        ),

        SocialButton(
          imageUrl:
              "https://img.icons8.com/?size=100&id=V5cGWnc9R4xj&format=png&color=000000",
          onTap: onGoogleTap,
        ),

        SocialButton(
          icon: Icons.apple,
          iconColor: Colors.black,
          onTap: onAppleTap,
        ),
      ],
    );
  }
}
