import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_template/features/auth/presentation/pages/home_page.dart';
import 'package:flutter_template/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_template/features/products/presentation/bloc/product_bloc.dart';
import 'package:flutter_template/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:flutter_template/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await di.init();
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
        ],
        child:
            BlocBuilder<ThemeCubit, ThemeMode>(builder: (context, themeMode) {
          return MaterialApp(
            title: 'Clean Architecture Template',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
            home: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is Authenticated) {
                  return const HomePage();
                } else {
                  return const LoginPage();
                }
              },
            ),
          );
        }));
  }
}
