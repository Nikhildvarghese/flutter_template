import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/bloc/network_status/network_status_bloc.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/pages/home_page.dart';
import 'package:flutter_template/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_template/features/products/data/models/product_model.dart';
import 'package:flutter_template/features/products/domain/entities/product_entity.dart';
import 'package:flutter_template/features/products/presentation/bloc/product_bloc.dart';
import 'package:flutter_template/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:flutter_template/injection_container.dart' as di;
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/offline/offline_initializer.dart';
import 'package:flutter_template/network_status_banner.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // ✅ Initialize Hive
    await Hive.initFlutter();

    // ✅ Register Hive adapters
    Hive.registerAdapter(ProductModelAdapter());
    Hive.registerAdapter(ProductCategoryAdapter());

    // ✅ Open product box
    final productBox = await Hive.openBox<ProductModel>('products');

    // ✅ Pass the box to DI init

    await di.init(productBox);
    await OfflineInitializer.init();
    runApp(const MyApp());
  } catch (e) {
    print('Initialization failed: $e');
    // Handle initialization failure
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => di.sl<AuthBloc>()..add(CheckAuthEvent()),
          ),
          BlocProvider(
            create: (context) => di.sl<ProductBloc>(),
          ),
          BlocProvider(create: (_) => di.sl<ThemeCubit>()),
          BlocProvider(
            create: (_) => di.sl<NetworkStatusBloc>(),
          ),
        ],
        child:
            BlocBuilder<ThemeCubit, ThemeMode>(builder: (context, themeMode) {
          return MaterialApp(
            title: 'Clean Architecture Template',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
            home: NetworkStatusListener(child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is Authenticated) {
                  return const HomePage();
                } else {
                  return const LoginPage();
                }
              },
            )),
          );
        }));
  }
}
