import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_routes.dart';
import '../services/stock_service.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _service = StockService.instance;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _facilityCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: _service.userName);
    _facilityCtrl = TextEditingController(text: _service.facilityName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _facilityCtrl.dispose();
    super.dispose();
  }

  void _save() {
    _service.userName = _nameCtrl.text.trim();
    _service.facilityName = _facilityCtrl.text.trim();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Profile saved')));
  }

  void _logout() {
    Navigator.pushNamedAndRemoveUntil(
        context, AppRoutes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 44, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  _service.userName,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(_service.facilityName),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Your name'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _facilityCtrl,
            decoration: const InputDecoration(labelText: 'Facility name'),
          ),
          const SizedBox(height: 24),
          CustomButton(label: 'Save', icon: Icons.save, onPressed: _save),
          const SizedBox(height: 12),
          CustomButton(
            label: 'Log out',
            icon: Icons.logout,
            color: AppColors.danger,
            onPressed: _logout,
          ),
        ],
      ),
    );
  }
}
