
import 'package:equatable/equatable.dart';

enum CrudStatus {
  initial,
  loading,
  loaded,
  error,
}

class CrudState<T> extends Equatable {
  final CrudStatus status;
  final List<T> items;
  final String? error;

  const CrudState({
    required this.status,
    this.items = const [],
    this.error,
  });

  factory CrudState.initial() {
    return const CrudState(status: CrudStatus.initial);
  }

  factory CrudState.loading() {
    return const CrudState(status: CrudStatus.loading);
  }

  factory CrudState.loaded(List<T> items) {
    return CrudState(
      status: CrudStatus.loaded,
      items: items,
    );
  }

  factory CrudState.failure(String error) {
    return CrudState(
      status: CrudStatus.error,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, items, error];
}
