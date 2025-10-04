import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state_provider.dart';
import 'providers/survey_provider.dart';
import 'providers/project_provider.dart';
import 'providers/wallet_provider.dart';
import 'screens/role_selector_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const BlueCarbonMRVApp());
}

class BlueCarbonMRVApp extends StatelessWidget {
  const BlueCarbonMRVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
        ChangeNotifierProvider(create: (_) => SurveyProvider()),
        ChangeNotifierProvider(create: (_) => ProjectProvider()),
        ChangeNotifierProvider(create: (_) => WalletProvider()),
      ],
      child: MaterialApp(
        title: 'Blue Carbon MRV',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const RoleSelectorScreen(),
      ),
    );
  }
}
