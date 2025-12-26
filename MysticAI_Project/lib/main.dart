import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'src/utils/app_theme.dart';
import 'src/routing/app_router.dart';
import 'src/services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase
  // Note: Ensure you put your actual URL and KEY in SupabaseService
  await SupabaseService().initialize();

  runApp(const ProviderScope(child: MysticApp()));
}

class MysticApp extends ConsumerWidget {
  const MysticApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goRouter = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'Mystic AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.mysticTheme,
      routerConfig: goRouter,
    );
  }
}
