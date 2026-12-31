import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import 'custom_button.dart';


class StackedAppBar extends StatelessWidget {
  const StackedAppBar({
    super.key,
    required this.topTitle,
    required this.bottomTitle,
    this.bottomTitleAlignment = Alignment.bottomLeft,
    this.showBackButton = false,
  });

  final String topTitle;
  final String bottomTitle;
  final Alignment bottomTitleAlignment;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      child: SizedBox(
        width: double.infinity,
        height: 220 + topPadding,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(AppAssets.appBarBackground, fit: BoxFit.cover),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.black],
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(topTitle, style: AppTextStyles.appBarTitle),
                      ),
                    ),
                    if (showBackButton)
                      Align(
                        alignment: Alignment.topLeft,
                        child: CircleActionButton(
                          icon: Icons.arrow_back,
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    Align(
                      alignment: bottomTitleAlignment,
                      child: Text(bottomTitle, style: AppTextStyles.appBarTitle),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
