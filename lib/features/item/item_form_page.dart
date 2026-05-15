import 'package:archbase_flutter/archbase_flutter.dart';
import 'package:flutter/material.dart';

import 'models/item.dart';
import 'item_repository.dart';

class ItemFormPage extends StatefulWidget {
  const ItemFormPage({super.key, this.existing});

  final Item? existing;

  @override
  State<ItemFormPage> createState() => _ItemFormPageState();
}

class _ItemFormPageState extends State<ItemFormPage> {
  late final TextEditingController _name;
  late ItemStatus _status;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _status = widget.existing?.status ?? ItemStatus.active;
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<String?> _submit() async {
    final repo = ItemRepository(ArchbaseBootstrap.api);
    final payload = {
      'name': _name.text.trim(),
      'status': _status.value,
    };
    try {
      if (widget.existing == null) {
        await repo.create(payload);
      } else {
        await repo.update(widget.existing!.id, payload);
      }
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> _delete() async {
    final repo = ItemRepository(ArchbaseBootstrap.api);
    try {
      await repo.delete(widget.existing!.id);
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ArchbaseCrudFormScreen(
      title: widget.existing == null ? 'Novo Item' : 'Editar Item',
      onSubmit: _submit,
      onDelete: widget.existing == null ? null : _delete,
      formBuilder: (context, formKey) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ArchbaseTextField(
              controller: _name,
              label: 'Nome',
              required: true,
              validator: ArchbaseValidators.required,
            ),
            const SizedBox(height: 12),
            ArchbaseDropdown.forEnum<ItemStatus>(
              label: 'Status',
              values: ItemStatus.values,
              value: _status,
              onChanged: (s) {
                if (s != null) setState(() => _status = s);
              },
            ),
          ],
        );
      },
    );
  }
}
