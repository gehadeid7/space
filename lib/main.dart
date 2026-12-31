import 'package:material_ui/material_ui.dart';

import 'constants/app_colors.dart';
import 'screens/explore_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.black,
      ),
      home: const ExploreScreen(),
    );
  }
}
