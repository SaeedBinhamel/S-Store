sealed class ProductEvent {}

class FetchProductEvent extends ProductEvent {}

class FetchProductEventByCategory extends ProductEvent {
  final String category;
  FetchProductEventByCategory({required this.category});
}

class FetchProductByIdtEvent extends ProductEvent {
  final int id;
  FetchProductByIdtEvent({required this.id});
}

class SearchProductEvent extends ProductEvent {
  final String query;
  SearchProductEvent(this.query);
}
