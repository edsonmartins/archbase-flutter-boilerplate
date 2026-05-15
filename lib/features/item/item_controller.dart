import 'package:archbase_flutter/archbase_flutter.dart';

import 'models/item.dart';
import 'item_repository.dart';

/// Estado da feature `Item`. Mantém a página atual + lista acumulada.
class ItemState extends ArchbaseControllerState {
  const ItemState({
    super.isLoading,
    super.error,
    this.items = const [],
    this.page = 0,
    this.hasMore = true,
    this.query,
  });

  final List<Item> items;
  final int page;
  final bool hasMore;
  final String? query;

  @override
  ItemState copyWith({
    bool? isLoading,
    String? error,
    bool clearError = false,
    List<Item>? items,
    int? page,
    bool? hasMore,
    String? query,
  }) {
    return ItemState(
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      query: query ?? this.query,
    );
  }
}

/// Controller da feature `Item`. Use `guard()` em volta de chamadas
/// async pra ter loading/erro automáticos.
class ItemController extends ArchbaseController<ItemState> {
  ItemController(this._repo) : super(const ItemState());

  final ItemRepository _repo;

  Future<void> loadFirstPage({String? query}) async {
    await guard(() async {
      final response = await _repo.list(page: 0, query: query);
      state = state.copyWith(
        items: response.content,
        page: 0,
        hasMore: response.hasMore,
        query: query,
      );
    });
  }

  Future<void> loadNextPage() async {
    if (!state.hasMore || state.isLoading) return;
    await guard(() async {
      final next = state.page + 1;
      final response = await _repo.list(page: next, query: state.query);
      state = state.copyWith(
        items: [...state.items, ...response.content],
        page: next,
        hasMore: response.hasMore,
      );
    });
  }

  Future<bool> save({String? id, required Map<String, dynamic> payload}) async {
    final result = await guard(() async {
      if (id == null) {
        await _repo.create(payload);
      } else {
        await _repo.update(id, payload);
      }
      await loadFirstPage(query: state.query);
      return true;
    });
    return result ?? false;
  }

  Future<bool> remove(String id) async {
    final result = await guard(() async {
      await _repo.delete(id);
      state = state.copyWith(
        items: state.items.where((i) => i.id != id).toList(),
      );
      return true;
    });
    return result ?? false;
  }
}
