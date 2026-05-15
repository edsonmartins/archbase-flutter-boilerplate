import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'models/item.dart';
import 'item_form_page.dart';
import 'item_repository.dart';

class ItemListPage extends StatelessWidget {
  const ItemListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = ItemRepository(ArchbaseBootstrap.api);

    return ArchbaseCrudListScreen<Item>(
      title: 'Item',
      loader: ({required page, required query, filters}) {
        return repo.list(page: page, query: query);
      },
      onCreate: () => _openForm(context),
      onItemTap: (item) => _openForm(context, existing: item),
      itemBuilder: (context, item, idx) => _ItemCard(item: item),
      emptyTitle: 'Nenhum item',
      emptyMessage: 'Toque no + para criar o primeiro',
      searchHint: 'Buscar…',
    );
  }

  Future<void> _openForm(BuildContext context, {Item? existing}) async {
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => ItemFormPage(existing: existing),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final color = item.status == ItemStatus.active
        ? Colors.green
        : Colors.grey;
    return ArchbaseCard(
      title: item.name,
      subtitle: 'ID: ${item.id}',
      leading: const Icon(LucideIcons.box),
      trailing: const Icon(LucideIcons.chevronRight),
      status: ArchbaseCardStatus(color: color, label: item.status.label),
    );
  }
}
