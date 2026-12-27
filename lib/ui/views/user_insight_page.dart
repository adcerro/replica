import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../ui/controllers/transaction_controller.dart';

import '../../domain/entities/user.dart';
import '../controllers/user_controller.dart';
import '../theme/app_colors.dart';

class UserInsightPage extends StatelessWidget {
  final UserController _userController = Get.find();
  final TransactionController _transactionController = Get.find();

  UserInsightPage({super.key});
  @override
  Widget build(BuildContext context) {
    final User? user = _userController.getLoggedUser();
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppColors.midnightPlum,
          collapsedHeight: 120,
          flexibleSpace: Container(
            margin: .all(15),
            alignment: .bottomLeft,
            child: RichText(
              text: TextSpan(
                text: 'INSIGHTS\n',
                style: TextTheme.of(
                  context,
                ).labelLarge?.copyWith(color: AppColors.mutedCloud),
                children: [
                  TextSpan(
                    text: 'Análisis',
                    style: TextTheme.of(context).headlineLarge?.copyWith(
                      fontWeight: .bold,
                      color: AppColors.cottonCloud,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        FutureBuilder(
          future: _transactionController.getUserTransactions(
            userEmail: user!.email,
          ),
          builder: ((context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              return SliverFillRemaining(
                child: Center(child: Text('Error: ${snapshot.error}')),
              );
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.twilightPlum,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.borderCloud),
                  ),
                  margin: const EdgeInsets.all(15),
                  height: MediaQuery.sizeOf(context).height / 4,
                  child: Column(
                    mainAxisAlignment: .center,
                    spacing: 10,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.honeyStarlight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          '📊',
                          style: TextTheme.of(context).headlineSmall,
                        ),
                      ),
                      Text(
                        'Registra gastos para ver tus análisis',
                        style: TextTheme.of(
                          context,
                        ).labelLarge?.copyWith(color: AppColors.mutedCloud),
                      ),
                    ],
                  ),
                ),
              );
            }
            return SliverList.builder(
              itemBuilder: (context, index) =>
                  ListTile(title: Text('${snapshot.data!.elementAt(index)}')),
              itemCount: snapshot.data!.length,
            );
          }),
        ),
      ],
    );
  }
}
