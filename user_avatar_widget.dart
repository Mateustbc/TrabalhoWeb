import 'package:flutter/material.dart';

/// Widget reutilizável para exibir o avatar de um usuário.
/// Mostra a imagem de rede se [avatarUrl] for válida,
/// ou a inicial do nome como fallback.
class UserAvatarWidget extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final double radius;

  const UserAvatarWidget({
    super.key,
    required this.avatarUrl,
    required this.name,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final hasAvatar = avatarUrl.isNotEmpty;
    final initial =
        name.isNotEmpty ? name[0].toUpperCase() : '?';

    return CircleAvatar(
      radius: radius,
      backgroundImage: hasAvatar ? NetworkImage(avatarUrl) : null,
      child: hasAvatar
          ? null
          : Text(
              initial,
              style: TextStyle(fontSize: radius * 0.8),
            ),
    );
  }
}
