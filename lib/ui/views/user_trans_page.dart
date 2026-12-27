import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../domain/entities/transaction.dart';
import '../../../ui/controllers/transaction_controller.dart';
import '../../../ui/widgets/u_trans_page_widgets/no_transaction_container.dart';
import '../../../ui/widgets/u_trans_page_widgets/transaction_list_tile.dart';
import '../../../ui/widgets/u_trans_page_widgets/transaction_modal_sheet.dart';
import '../../domain/entities/user.dart';
import '../controllers/user_controller.dart';
import '../theme/app_colors.dart';

class UserTransactionPage extends StatefulWidget {
  const UserTransactionPage({super.key});
  @override
  State<UserTransactionPage> createState() => _UserTransactionPageState();
}

class _UserTransactionPageState extends State<UserTransactionPage> {
  final UserController _userController = Get.find();
  final TransactionController _transactionController = Get.find();
  late User? user = _userController.getLoggedUser();
  late Future<List<Transaction>?> userTransactions;

  @override
  void initState() {
    super.initState();
    userTransactions = _transactionController.getUserTransactions(
      userEmail: user!.email,
    );
  }

  void addTransaction() {
    showModalBottomSheet(
      context: context,
      scrollControlDisabledMaxHeightRatio:
          MediaQuery.sizeOf(context).height > 1000 ? .5 : .65,
      builder: (context) => TransactionModalSheet(
        onSaveClicked: (transaction) async {
          await _transactionController.addTransaction(transaction: transaction);
          setState(() {
            userTransactions = _transactionController.getUserTransactions(
              userEmail: _userController.getLoggedUser()!.email,
            );
          });
        },
      ),
    );
  }

  void editTransaction(Transaction transaction) {
    showModalBottomSheet(
      scrollControlDisabledMaxHeightRatio:
          MediaQuery.sizeOf(context).height > 1000 ? .5 : .65,
      context: context,
      builder: (context) => TransactionModalSheet(
        baseTransaction: transaction,
        onSaveClicked: (transaction) async {
          await _transactionController.updateTransaction(
            transaction: transaction,
          );
          setState(() {
            userTransactions = _transactionController.getUserTransactions(
              userEmail: _userController.getLoggedUser()!.email,
            );
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_userController.getLoggedUser() == null) {
      Get.offAllNamed('/start');
    }
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          backgroundColor: AppColors.midnightPlum,
          collapsedHeight: 120,
          flexibleSpace: Container(
            margin: .all(15),
            alignment: .bottomCenter,
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    text: 'REGISTRO\n',
                    style: TextTheme.of(context).labelLarge?.copyWith(
                      color: AppColors.mutedCloud,
                    ),
                    children: [
                      TextSpan(
                        text: 'Movimientos',
                        style: TextTheme.of(context).headlineLarge?.copyWith(
                          fontWeight: .bold,
                          color: AppColors.cottonCloud,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.blushBerry,
                    foregroundColor: AppColors.midnightPlum,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    addTransaction();
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
        ),
        FutureBuilder(
          future: userTransactions,
          initialData: [],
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
                child: NoTransactionContainer(onCreate: addTransaction),
              );
            }
            List<MapEntry<DateTime, List<Transaction>>> groupedTransactions =
                _transactionController
                    .groupTransactionsByDate()
                    .reversed
                    .toList();

            return SliverList.builder(
              itemCount: groupedTransactions.length,
              itemBuilder: (context, index) {
                MapEntry<DateTime, List<Transaction>> entry =
                    groupedTransactions[index];
                double totalForDate = 0;
                for (Transaction trans in entry.value) {
                  totalForDate += trans.value;
                }
                return Padding(
                  padding: .all(15),
                  child: Column(
                    spacing: 10,
                    children: [
                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            '${entry.key.day}/${entry.key.month}/${entry.key.year}',
                            style: TextTheme.of(context).labelMedium?.copyWith(
                              color: AppColors.mutedCloud,
                              fontWeight: .bold,
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              thickness: 0.75,
                              color: AppColors.dividerCloud,
                            ),
                          ),
                          Text(
                            '\$ ${totalForDate.abs()}',
                            style: TextTheme.of(context).labelMedium?.copyWith(
                              color: AppColors.cottonCloud,
                              fontWeight: .bold,
                            ),
                          ),
                        ],
                      ),
                      ...entry.value.map(
                        (transaction) => TransactionListTile(
                          transaction: transaction,
                          onDelete: () async {
                            await _transactionController.deleteTransaction(
                              transaction: transaction,
                            );
                            setState(() {
                              userTransactions = _transactionController
                                  .getUserTransactions(
                                    userEmail: _userController
                                        .getLoggedUser()!
                                        .email,
                                  );
                            });
                          },
                          onEdit: () {
                            editTransaction(transaction);
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
