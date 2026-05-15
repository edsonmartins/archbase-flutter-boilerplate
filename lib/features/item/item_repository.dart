import 'package:archbase_flutter/archbase_flutter.dart';

import 'models/item.dart';

/// Camada fina sobre o [ArchbaseApiClient] para `Item`. Cuida de
/// serializar/deserializar e expor a paginação.
class ItemRepository {
  ItemRepository(this._api);

  final ArchbaseApiClient _api;

  Future<PaginatedResponse<Item>> list({
    required int page,
    int size = 20,
    String? query,
  }) async {
    final response = await _api.getPaged<Item>(
      '/items',
      Item.fromJson,
      queryParameters: {
        'page': page,
        'size': size,
        if (query != null && query.isNotEmpty) 'query': query,
      },
    );
    return response.orThrow();
  }

  Future<Item> get(String id) async {
    final response = await _api.getJson<Item>(
      '/items/$id',
      Item.fromJson,
    );
    return response.orThrow();
  }

  Future<Item> create(Map<String, dynamic> payload) async {
    final response = await _api.postJson<Item>(
      '/items',
      payload,
      Item.fromJson,
    );
    return response.orThrow();
  }

  Future<Item> update(String id, Map<String, dynamic> payload) async {
    final response = await _api.putJson<Item>(
      '/items/$id',
      payload,
      Item.fromJson,
    );
    return response.orThrow();
  }

  Future<void> delete(String id) async {
    final response = await _api.delete('/items/$id');
    response.orThrow();
  }
}
