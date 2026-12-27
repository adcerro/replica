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
      backgroundColor: AppColors.midnightPlum,
      body: switch (_selectedIndex) {
        0 => const UserMainPage(),
        1 => const UserTransactionPage(),
        2 => const UserBudgetPage(),
        3 => UserInsightPage(),
        4 => const UserInfoPage(),
        _ => const UserMainPage(),
      },
      bottomNavigationBar: NavigationBar(
        shadowColor: AppColors.shadowDark,
        backgroundColor: AppColors.twilightPlum,
        indicatorColor: AppColors.blushBerry,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextTheme.of(context).labelSmall?.copyWith(
            fontSize: MediaQuery.sizeOf(context).width < 500 ? 9 : 12,
            color: states.contains(WidgetState.selected)
                ? AppColors.cottonCloud
                : AppColors.mutedCloud,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
        destinations: const [
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.house, color: AppColors.mutedCloud),
            selectedIcon: FaIcon(
              FontAwesomeIcons.house,
              color: AppColors.midnightPlum,
            ),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: FaIcon(FontAwesomeIcons.list, color: AppColors.mutedCloud),
            selectedIcon: FaIcon(
              FontAwesomeIcons.list,
              color: AppColors.midnightPlum,
            ),
            label: 'Movimientos',
          ),
          NavigationDestination(
            icon: FaIcon(
              FontAwesomeIcons.moneyBills,
              color: AppColors.mutedCloud,
            ),
            selectedIcon: FaIcon(
              FontAwesomeIcons.moneyBills,
              color: AppColors.midnightPlum,
            ),
            label: 'Presupuesto',
          ),
          NavigationDestination(
            icon: Icon(Icons.signal_cellular_alt, color: AppColors.mutedCloud),
            selectedIcon: Icon(
              Icons.signal_cellular_alt,
              color: AppColors.midnightPlum,
            ),
            label: 'Análisis',
          ),
          NavigationDestination(
            icon: Icon(Icons.person, color: AppColors.mutedCloud),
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
