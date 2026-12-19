import '../Entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProduct();
  Future<List<Product>> getProductByCategory(String category);
  Future<Product> getProductById(int id);
  Future<List<Product>> searchProduct(String name);
}
