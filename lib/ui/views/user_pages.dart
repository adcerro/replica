import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../ui/views/user_budget_page.dart';
import '../../../ui/views/user_info_page.dart';
import '../../../ui/views/user_insight_page.dart';
import '../../../ui/views/user_main_page.dart';
import '../../../ui/views/user_trans_page.dart';
import '../theme/app_colors.dart';

class UserPages extends StatefulWidget {
  const UserPages({super.key});
  @override
  State<UserPages> createState() => _UserPagesState();
}

class _UserPagesState extends State<UserPages> {
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cottonCloud,
      body: switch (_selectedIndex) {
        0 => const UserMainPage(),
        1 => const UserTransactionPage(),
        2 => const UserBudgetPage(),
        3 => UserInsightPage(),
        4 => const UserInfoPage(),
        _ => const UserMainPage(),
      },
      bottomNavigationBar: NavigationBar(
        shadowColor: AppColors.shadowPlum,
        backgroundColor: AppColors.cottonCloud.withValues(alpha: 0.96),
        indicatorColor: AppColors.blushBerry,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
        labelTextStyle: WidgetStatePropertyAll(
          TextTheme.of(context).labelSmall?.copyWith(
            fontSize: MediaQuery.sizeOf(context).width < 500 ? 9 : 12,
            color: AppColors.midnightPlum,
            fontWeight: FontWeight.w600,
          ),
        ),
        destinations: const [
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.house, color: AppColors.mutedPlum),
            selectedIcon: FaIcon(
              FontAwesomeIcons.house,
              color: AppColors.midnightPlum,
            ),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.list, color: AppColors.mutedPlum),
            selectedIcon: FaIcon(
              FontAwesomeIcons.list,
              color: AppColors.midnightPlum,
            ),
            label: 'Movimientos',
          ),
          NavigationDestination(
            icon: FaIcon(
              FontAwesomeIcons.moneyBills,
              color: AppColors.mutedPlum,
            ),
            selectedIcon: FaIcon(
              FontAwesomeIcons.moneyBills,
              color: AppColors.midnightPlum,
            ),
            label: 'Presupuesto',
          ),
          NavigationDestination(
            icon: Icon(Icons.signal_cellular_alt, color: AppColors.mutedPlum),
            selectedIcon: Icon(
              Icons.signal_cellular_alt,
              color: AppColors.midnightPlum,
            ),
            label: 'Análisis',
          ),
          NavigationDestination(
            icon: Icon(Icons.person, color: AppColors.mutedPlum),
            selectedIcon: Icon(Icons.person, color: AppColors.midnightPlum),
            label: 'Perfil',
          ),
        ],
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
      ),
    );
  }
}
