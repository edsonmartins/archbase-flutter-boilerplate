import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'models/item.dart';

class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return ArchbaseDetailScreen(
      title: item.name,
      subtitle: 'ID: ${item.id}',
      sections: [
        ArchbaseDetailSection(
          title: 'Resumo',
          icon: LucideIcons.info,
          builder: (_) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nome: ${item.name}'),
                const SizedBox(height: 8),
                Text('Status: ${item.status.label}'),
                if (item.createdAt != null) ...[
                  const SizedBox(height: 8),
                  Text('Criado em: ${item.createdAt}'),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
