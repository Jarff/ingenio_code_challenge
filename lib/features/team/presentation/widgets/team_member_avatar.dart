import 'package:flutter/material.dart';

class TeamMemberAvatar extends StatefulWidget {
  const TeamMemberAvatar({
    super.key,
    required this.imageUrl,
    required this.initials,
  });

  final String imageUrl;
  final String initials;

  @override
  State<TeamMemberAvatar> createState() => _TeamMemberAvatarState();
}

class _TeamMemberAvatarState extends State<TeamMemberAvatar> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    final showImage = widget.imageUrl.isNotEmpty && !_hasError;

    return CircleAvatar(
      backgroundImage: showImage ? NetworkImage(widget.imageUrl) : null,
      onBackgroundImageError: showImage ? (_, _) => setState(() => _hasError = true) : null,
      child: showImage ? null : Text(widget.initials),
    );
  }
}
