import 'package:archbase_flutter/archbase_flutter.dart';

/// Estados possíveis para [Item]. Ajuste conforme o domínio.
enum ItemStatus with LabeledEnum {
  active('ACTIVE', 'Ativo'),
  inactive('INACTIVE', 'Inativo');

  const ItemStatus(this.value, this.label);

  @override
  final String value;
  @override
  final String label;
}

/// Item — modelo gerado pelo `archbase` CLI.
///
/// Edite para refletir os campos reais do domínio.
class Item implements BaseDto {
  Item({
    required this.id,
    required this.name,
    required this.status,
    this.createdAt,
  });

  final String id;
  final String name;
  final ItemStatus status;
  final DateTime? createdAt;

  Item copyWith({
    String? name,
    ItemStatus? status,
    DateTime? createdAt,
  }) {
    return Item(
      id: id,
      name: name ?? this.name,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'status': status.value,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
  };

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'].toString(),
      name: json['name']?.toString() ?? '',
      status: LabeledEnums.fromString(
        ItemStatus.values,
        json['status']?.toString(),
      ),
      createdAt: JsonParse.date(json['createdAt']),
    );
  }
}
