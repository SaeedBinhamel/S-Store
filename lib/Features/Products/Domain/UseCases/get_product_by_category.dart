import '../Entities/product.dart';
import '../Repositories/product_repository.dart';

class GetProductByCategory {
  final ProductRepository repository;
  GetProductByCategory(this.repository);
  Future<List<Product>> call(String category) {
    return repository.getProductByCategory(category);
  }
}
