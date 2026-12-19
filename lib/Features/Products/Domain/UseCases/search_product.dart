import 'package:electronic_ptoject/Features/Products/Domain/Repositories/product_repository.dart';
import '../Entities/product.dart';

class SearchProduct {
  final ProductRepository repository;
  SearchProduct(this.repository);
  Future<List<Product>> call(String query) {
    return repository.searchProduct(query);
  }
}
