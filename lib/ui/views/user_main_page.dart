import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../ui/controllers/transaction_controller.dart';
import '../../../ui/controllers/user_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_background.dart';
import '../../../ui/widgets/category_card.dart';

class UserMainPage extends StatefulWidget {
  const UserMainPage({super.key});
  @override
  State<UserMainPage> createState() => _UserMainPageState();
}

class _UserMainPageState extends State<UserMainPage> {
  final UserController _userController = Get.find();
  final TransactionController _transactionController = Get.find();
  bool hideNumbers = false;
  GradientBackgroundColor bgColor = .okay;

  String dateFormat() {
    DateTime date = DateTime.now().toLocal();
    String weekDay = switch (date.weekday) {
      1 => 'Lunes',
      2 => 'Martes',
      3 => 'Miércoles',
      4 => 'Jueves',
      5 => 'Viernes',
      6 => 'Sábado',
      7 => 'Domingo',
      _ => '',
    };
    String month = switch (date.month) {
      1 => 'Enero',
      2 => 'Febrero',
      3 => 'Marzo',
      4 => 'Abril',
      5 => 'Mayo',
      6 => 'Junio',
      7 => 'Julio',
      8 => 'Agosto',
      9 => 'Septiembre',
      10 => 'Octubre',
      11 => 'Noviembre',
      12 => 'Diciembre',
      _ => '',
    };
    return '$weekDay, ${date.day} de $month';
  }

  @override
  Widget build(BuildContext context) {
    if (_userController.getLoggedUser() == null) {
      Get.offAllNamed('/start');
    }
    TextStyle? littleTextStyle = TextTheme.of(context).bodyMedium
        ?.copyWith(color: AppColors.cottonCloud.withValues(alpha: 0.85));
    double spentFraction =
        _transactionController
            .getMonthTotal(month: DateTime.now().month)
            .abs() /
        _userController.getLoggedUser()!.budget;
    double remainingBudget =
        _userController.getLoggedUser()!.budget -
        _transactionController.getMonthTotal(month: DateTime.now().month).abs();

    String statusMessage = 'Vas bien';
    if (spentFraction >= 0.5 && spentFraction < 0.7) {
      statusMessage = 'Cuidado, vas por encima';
      bgColor = .warning;
    } else if (spentFraction > 0.7) {
      statusMessage = 'Te estas pasando';
      bgColor = .danger;
    }

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: .circular(12),
              bottomLeft: .circular(12),
            ),
          ),
          floating: true,
          stretchTriggerOffset: 100,
          collapsedHeight: 300,
          expandedHeight: 300,
          title: Row(
            children: [
              Spacer(),
              PopupMenuButton(
                style: IconButton.styleFrom(
                  foregroundColor: AppColors.cottonCloud,
                  backgroundColor: AppColors.cottonCloud.withValues(
                    alpha: 0.16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  side: BorderSide(
                    color: AppColors.cottonCloud.withValues(alpha: 0.24),
                  ),
                ),
                icon: Icon(Icons.menu),
                itemBuilder: (context) {
                  return [
                    PopupMenuItem(
                      child: Text('Ocultar montos ${hideNumbers ? '✓' : ''}'),
                      onTap: () {
                        setState(() {
                          hideNumbers = !hideNumbers;
                        });
                      },
                    ),
                  ];
                },
              ),
            ],
          ),
          flexibleSpace: ClipRRect(
            borderRadius: .only(
              bottomLeft: .circular(14),
              bottomRight: .circular(14),
            ),
            child: GradientBackground(
              color: bgColor,
              child: Container(
                margin: EdgeInsets.fromLTRB(15, 16, 15, 25),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: .end,
                  crossAxisAlignment: .start,
                  children: [
                    Text(dateFormat(), style: littleTextStyle),
                    Spacer(),
                    Text(statusMessage, style: littleTextStyle),
                    Text(
                      hideNumbers ? '****' : '\$ $remainingBudget',
                      style: TextTheme.of(context).displayLarge?.copyWith(
                        fontWeight: .bold,
                        color: AppColors.cottonCloud,
                      ),
                    ),
                    Text(
                      'Disponible para gastar de tu presupuesto',
                      style: littleTextStyle,
                    ),
                    LinearProgressIndicator(
                      value: spentFraction,
                      minHeight: 15,
                      backgroundColor: AppColors.cottonCloud.withValues(
                        alpha: 0.18,
                      ),
                      color: switch (bgColor) {
                        .danger => AppColors.peachyCoral,
                        .warning => AppColors.honeyStarlight,
                        _ => AppColors.mintSpark,
                      },
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 10)),
        SliverFloatingHeader(
          child: Row(
            mainAxisSize: .min,
            children: [
              Container(
                height: 15,
                width: 5,
                margin: EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: AppColors.blushBerry,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              Text(
                'Bolsillos',
                style: TextTheme.of(context).labelLarge?.copyWith(
                  color: AppColors.mutedPlum,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.pureWhite,
              borderRadius: BorderRadius.circular(12),
              boxShadow: kElevationToShadow[1],
            ),
            child: Column(
              children: [
                CategoryCard(
                  foregroundColor: AppColors.blushBerry,
                  emojiIcon: '🎮',
                  title: 'Recreación',
                  spent: 0,
                  budget: 0,
                  hideAmmounts: hideNumbers,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
