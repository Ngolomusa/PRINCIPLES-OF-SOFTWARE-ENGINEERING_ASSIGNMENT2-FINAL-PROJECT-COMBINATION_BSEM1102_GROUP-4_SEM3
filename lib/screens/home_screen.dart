import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../constants/app_strings.dart';
import '../services/stock_service.dart';
import '../widgets/app_logo.dart';
import '../widgets/custom_button.dart';
import '../widgets/summary_card.dart';

class _Nav {
  final String label;
  final IconData icon;
  final String route;
  const _Nav(this.label, this.icon, this.route);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StockService _service = StockService.instance;

  static const List<_Nav> _menu = [
    _Nav('Register Medicine', Icons.add_box, AppRoutes.register),
    _Nav('All Medicines', Icons.medication, AppRoutes.medicines),
    _Nav('Receive Stock', Icons.inventory, AppRoutes.receive),
    _Nav('Current Stock', Icons.list_alt, AppRoutes.stock),
    _Nav('Dispense Medicine', Icons.outbox, AppRoutes.dispense),
    _Nav('Stock Adjustment', Icons.tune, AppRoutes.adjust),
    _Nav('Reports', Icons.bar_chart, AppRoutes.reports),
    _Nav('Low Stock', Icons.warning, AppRoutes.lowStock),
    _Nav('Expiry Alerts', Icons.event_busy, AppRoutes.expiry),
    _Nav('Dispensing Records', Icons.history, AppRoutes.records),
    _Nav('Settings', Icons.settings, AppRoutes.settings),
    _Nav('Help', Icons.help_outline, AppRoutes.help),
    _Nav('About', Icons.info_outline, AppRoutes.about),
  ];

  void _open(String route) {
    Navigator.pushNamed(context, route).then((_) => setState(() {}));
  }

  void _onNavTap(int index) {
    const routes = [
      null,
      AppRoutes.stock,
      AppRoutes.dispense,
      AppRoutes.reports,
      AppRoutes.profile,
    ];
    final route = routes[index];
    if (route != null) _open(route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: _service.alertCount > 0,
              label: Text('${_service.alertCount}'),
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () => _open(AppRoutes.notifications),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: AppColors.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const AppLogo(size: 56),
                  const SizedBox(height: 10),
                  Text(
                    _service.userName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _service.facilityName,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ..._menu.map((n) => ListTile(
                  leading: Icon(n.icon),
                  title: Text(n.label),
                  onTap: () {
                    Navigator.pop(context);
                    _open(n.route);
                  },
                )),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const AppLogo(size: 56),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, ${_service.userName}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          _service.facilityName,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Dashboard',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [
                SummaryCard(
                  title: 'Total Medicines',
                  value: '${_service.totalMedicines}',
                  icon: Icons.medication,
                  color: AppColors.primary,
                ),
                SummaryCard(
                  title: 'Low Stock',
                  value: '${_service.lowStockCount}',
                  icon: Icons.warning_amber_rounded,
                  color: AppColors.danger,
                ),
                SummaryCard(
                  title: 'Expiring Soon',
                  value: '${_service.expiringSoonCount}',
                  icon: Icons.schedule,
                  color: AppColors.warning,
                ),
                SummaryCard(
                  title: 'Total Dispensed',
                  value: '${_service.totalDispensed}',
                  icon: Icons.local_pharmacy,
                  color: AppColors.info,
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Register',
                    icon: Icons.add,
                    onPressed: () => _open(AppRoutes.register),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Receive',
                    icon: Icons.inventory,
                    onPressed: () => _open(AppRoutes.receive),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Dispense',
                    icon: Icons.outbox,
                    onPressed: () => _open(AppRoutes.dispense),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Medicines',
                    icon: Icons.medication,
                    onPressed: () => _open(AppRoutes.medicines),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2), label: 'Stock'),
          BottomNavigationBarItem(
              icon: Icon(Icons.medical_services), label: 'Dispense'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
