import 'package:flutter/material.dart';
import '../constants/app_strings.dart';
import '../widgets/app_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppLogo(size: 100),
              SizedBox(height: 16),
              Text(
                AppStrings.appName,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(AppStrings.appSubtitle, textAlign: TextAlign.center),
              SizedBox(height: 8),
              Text('Version ${AppStrings.version}'),
            ],
          ),
        ),
      ),
    );
  }
}
