import 'package:electronic_ptoject/Features/Cart/Presentation/Cubit/cart_cubit.dart';
import 'package:electronic_ptoject/Features/Products/Domain/UseCases/get_product_by_category.dart';
import 'package:electronic_ptoject/Features/Products/Domain/UseCases/get_product_by_id.dart';
import 'package:electronic_ptoject/Features/Products/Domain/UseCases/get_products.dart';
import 'package:electronic_ptoject/Features/Products/Domain/UseCases/search_product.dart';
import 'package:get_it/get_it.dart';
import '../../Features/Products/Data/Datasource/product_data_sources.dart';
import '../../Features/Products/Data/Repositories_Implementation/product_repository_imp.dart';
import '../../Features/Products/Domain/Repositories/product_repository.dart';
import '../../Features/Products/Presentation/Bloc/product_bloc/product_bloc.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  //Product Data Source
  getIt.registerLazySingleton<ProductDataSources>(
    () => ProductDataSources(),
  ); //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.

  //Product Repository Implementation with repo
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImp(getIt<ProductDataSources>()),
  ); //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.

  //GetProducts Repository
  getIt.registerLazySingleton<GetProducts>(
    //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.
    () => GetProducts(getIt<ProductRepository>()),
  );

  // GetProductById
  getIt.registerLazySingleton<GetProductById>(
    //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.
    () => GetProductById(getIt<ProductRepository>()),
  );

  // GetProductByCategory
  getIt.registerLazySingleton<GetProductByCategory>(
    //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.
    () => GetProductByCategory(getIt<ProductRepository>()),
  );

  // Search
  getIt.registerLazySingleton<SearchProduct>(
    //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.
    () => SearchProduct(getIt<ProductRepository>()),
  );

  //Product Bloc
  getIt.registerFactory<ProductBloc>(
    //	ينشئ كائنًا جديدًا في كل مرة تطلبه.
    () => ProductBloc(
      getIt<GetProducts>(),
      getIt<GetProductById>(),
      getIt<GetProductByCategory>(),
      getIt<SearchProduct>(),
    ),
  );

  // Cart Cubit
  getIt.registerLazySingleton<CartCubit>(
    //ينشئ كائنًا واحدًا عند أول طلب، ثم يعيد استخدامه.
    () => CartCubit(),
  );
}
