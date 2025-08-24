import 'package:flutter/widgets.dart';
import 'package:flutter_template/features/products/data/models/product_model.dart';
import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';

class OfflineInitializer {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Initialize Hive with Flutter support
    await Hive.initFlutter();

    // TODO: Register feature-specific adapters here later
    // Example: Hive.registerAdapter(ProductModelAdapter());

    // TODO: Open boxes here later
    // Example: await Hive.openBox<ProductModel>('products');
    //  // Register adapters
    // Hive.registerAdapter(ProductModelAdapter());
    // Hive.registerAdapter(ProductCategoryAdapter());

    // // Open boxes
    // await Hive.openBox<ProductModel>('products');
  }
}
