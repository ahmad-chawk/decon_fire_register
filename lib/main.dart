import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/project_details_screen.dart';

void main() {
  runApp(const DeconFireRegisterApp());
}

class DeconFireRegisterApp extends StatelessWidget {
  const DeconFireRegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Decon Fire Register',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const ProjectDetailsScreen(),
    );
  }
}
