import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'constants/app_routes.dart';
import 'constants/app_strings.dart';
import 'constants/app_theme.dart';
import 'constants/supabase_config.dart';
import 'models/medicine.dart';
import 'screens/about_screen.dart';
import 'screens/current_stock_screen.dart';
import 'screens/dispense_screen.dart';
import 'screens/dispensing_records_screen.dart';
import 'screens/edit_medicine_screen.dart';
import 'screens/expiry_alert_screen.dart';
import 'screens/help_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/low_stock_screen.dart';
import 'screens/medicine_detail_screen.dart';
import 'screens/medicine_list_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/receive_stock_screen.dart';
import 'screens/register_medicine_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/stock_adjustment_screen.dart';
import 'services/stock_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );
  await StockService.instance.loadMedicines();
  await StockService.instance.loadStock();
  await StockService.instance.loadRecords();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.register: (_) => const RegisterMedicineScreen(),
        AppRoutes.receive: (_) => const ReceiveStockScreen(),
        AppRoutes.stock: (_) => const CurrentStockScreen(),
        AppRoutes.dispense: (_) => const DispenseScreen(),
        AppRoutes.adjust: (_) => const StockAdjustmentScreen(),
        AppRoutes.reports: (_) => const ReportsScreen(),
        AppRoutes.lowStock: (_) => const LowStockScreen(),
        AppRoutes.expiry: (_) => const ExpiryAlertScreen(),
        AppRoutes.records: (_) => const DispensingRecordsScreen(),
        AppRoutes.medicines: (_) => const MedicineListScreen(),
        AppRoutes.notifications: (_) => const NotificationsScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.help: (_) => const HelpScreen(),
        AppRoutes.about: (_) => const AboutScreen(),
      },
      onGenerateRoute: (settings) {
        final args = settings.arguments;
        if (args is Medicine) {
          if (settings.name == AppRoutes.medicineDetail) {
            return MaterialPageRoute(
              builder: (_) => MedicineDetailScreen(medicine: args),
            );
          }
          if (settings.name == AppRoutes.editMedicine) {
            return MaterialPageRoute(
              builder: (_) => EditMedicineScreen(medicine: args),
            );
          }
        }
        return null;
      },
    );
  }
}
