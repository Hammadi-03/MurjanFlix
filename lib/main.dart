import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'bloc/locale/locale_cubit.dart';
import 'core/di/service_locator.dart';
import 'core/l10n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await initDependencies();

  final localeCubit = LocaleCubit();
  await localeCubit.loadSaved();

  runApp(BlocProvider.value(value: localeCubit, child: const MurjanFlixApp()));
}

class MurjanFlixApp extends StatelessWidget {
  const MurjanFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) => _AppView(locale: locale),
    );
  }
}

class _AppView extends StatelessWidget {
  final Locale locale;
  const _AppView({required this.locale});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title                     : 'MurjanFlix',
      debugShowCheckedModeBanner: false,
      theme                     : AppTheme.dark(),
      routerConfig              : appRouter,
      locale                    : locale,
      supportedLocales          : AppLocalizations.supportedLocales,
      localizationsDelegates    : const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
