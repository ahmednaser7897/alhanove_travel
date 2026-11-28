import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/helpers/luanch_url.dart';
import '../../data/models/contact_us_model.dart';

class SocialIcons extends StatelessWidget {
  final List<SocialMediaModel> socialMedia;
  const SocialIcons({super.key, required this.socialMedia});

  FaIconData _getIconData(String name) {
    switch (name.toLowerCase()) {
      case 'facebook':
        return FontAwesomeIcons.facebook;
      case 'youtube':
        return FontAwesomeIcons.youtube;
      case 'whatsapp':
        return FontAwesomeIcons.whatsapp;
      case 'instagram':
        return FontAwesomeIcons.instagram;
      case 'x':
      case 'twitter':
        return FontAwesomeIcons.xTwitter;
      case 'snapchat':
        return FontAwesomeIcons.snapchat;
      case 'tiktok':
        return FontAwesomeIcons.tiktok;
      default:
        return FontAwesomeIcons.link;
    }
  }

  Color _getColor(String name) {
    switch (name.toLowerCase()) {
      case 'facebook':
        return const Color(0xFF1877F2);
      case 'youtube':
        return const Color(0xFFFF0000);
      case 'whatsapp':
        return const Color(0xFF25D366);
      case 'instagram':
        return const Color(0xFFE4405F);
      case 'snapchat':
        return const Color(0xFFFFFC00);
      case 'x':
      case 'twitter':
      case 'tiktok':
      default:
        return Colors.black;
    }
  }

  Color _getIconColor(String name) {
    if (name.toLowerCase() == 'snapchat') {
      return Colors.black;
    }
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    if (socialMedia.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.center,
      children: socialMedia.map((item) {
        return _buildSocialIcon(model: item);
      }).toList(),
    );
  }

  Widget _buildSocialIcon({required SocialMediaModel model}) {
    return InkWell(
      onTap: () {
        if (model.link != null && model.link!.isNotEmpty) {
          LaunchHelper.openLink(model.link!);
        }
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: _getColor(model.name ?? ''),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: _getColor(model.name ?? '').withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: FaIcon(
            _getIconData(model.name ?? ''),
            color: _getIconColor(model.name ?? ''),
            size: 24,
          ),
        ),
      ),
    );
  }
}
