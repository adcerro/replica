import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:loggy/loggy.dart';

import '../../../domain/entities/transaction.dart';
import '../../../ui/controllers/user_controller.dart';
import '../../theme/app_colors.dart';

class TransactionModalSheet extends StatefulWidget {
  final ValueSetter<Transaction>? onSaveClicked;
  final Transaction? baseTransaction;
  const TransactionModalSheet({
    super.key,
    this.onSaveClicked,
    this.baseTransaction,
  });
  @override
  State<TransactionModalSheet> createState() => _TransactionModalSheetState();
}

class _TransactionModalSheetState extends State<TransactionModalSheet> {
  Color indicatorColor = AppColors.peachyCoral;
  bool incomeLabelBackground = true;
  DateTime today = DateTime.now().toLocal();
  DateTime? pickedDate;
  final UserController _userController = Get.find();
  final TextEditingController transactionTextController =
      TextEditingController();
  final TextEditingController categoryTextController = TextEditingController();
  void registerTransaction({bool isExpense = true}) {
    double? amount = double.tryParse(
      transactionTextController.text.split(' ').last,
    );
    String label = transactionTextController.text
        .replaceFirst(amount.toString(), "")
        .trim();
    if (amount == null || label.isEmpty) {
      logError('Cannot parse transaction label/value');
      transactionTextController.text = 'Formato incorrecto';
      return;
    }
    widget.onSaveClicked!(
      Transaction(
        label: label,
        userEmail: _userController.getLoggedUser()!.email,
        value: isExpense ? amount * -1 : amount.abs(),
        dateTime: pickedDate ?? (widget.baseTransaction?.dateTime ?? today),
        category:
            widget.baseTransaction?.category ?? categoryTextController.text,
      ),
    );
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final Color slateColor = AppColors.mutedCloud;
    final enabledBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.borderCloud),
      borderRadius: BorderRadius.circular(12),
    );
    final focusedBorder = OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.blushBerry, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    );
    bool isEdit = widget.baseTransaction != null;
    if (isEdit) {
      transactionTextController.text = widget.baseTransaction!.label;
    }
    return Container(
      padding: const EdgeInsets.all(10),
      color: AppColors.twilightPlum,
      child: DefaultTabController(
        length: 2,
        child: Column(
          mainAxisAlignment: .spaceAround,
          spacing: 10,
          children: [
            Container(
              height: 5,
              width: 40,
              decoration: BoxDecoration(
                color: AppColors.blushBerry,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  isEdit ? 'Editar gasto' : 'Nuevo gasto',
                  style: TextTheme.of(context).headlineSmall?.copyWith(
                    fontWeight: .bold,
                    color: AppColors.cottonCloud,
                  ),
                  textAlign: .start,
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    foregroundColor: AppColors.mutedCloud,
                  ),
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close_sharp),
                ),
              ],
            ),
            Stack(
              alignment: .bottomEnd,
              children: [
                TextField(
                  controller: transactionTextController,
                  style: const TextStyle(color: AppColors.cottonCloud),
                  decoration: InputDecoration(
                    focusedBorder: focusedBorder,
                    enabledBorder: enabledBorder,
                    hintText: 'ej. Café 8000',
                    hintStyle: TextTheme.of(context).bodyMedium
                        ?.copyWith(color: slateColor),
                    filled: true,
                    fillColor: AppColors.raisedPlum,
                    focusColor: AppColors.raisedPlum,
                  ),
                  maxLines: 2,
                ),
                Container(
                  margin: const EdgeInsets.only(right: 5, bottom: 5),
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.softCloudTint,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Text('🎤'),
                  ),
                ),
              ],
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.raisedPlum,
                foregroundColor: AppColors.cottonCloud,
                fixedSize: Size(.maxFinite, 40),
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: .circular(14),
                  side: enabledBorder.borderSide,
                ),
              ),
              onPressed: isEdit
                  ? null
                  : () async {
                      pickedDate = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      setState(() {});
                    },
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    pickedDate == null
                        ? isEdit
                              ? '${widget.baseTransaction!.dateTime.day}/'
                                    '${widget.baseTransaction!.dateTime.month}/'
                                    '${widget.baseTransaction!.dateTime.year}'
                              : '${today.day}/${today.month}/${today.year}'
                        : '${pickedDate!.day}/${pickedDate!.month}/${pickedDate!.year}',
                    textAlign: .left,
                  ),
                  Icon(Icons.calendar_month),
                ],
              ),
            ),
            TabBar(
              onTap: (value) {
                if (value != 0) {
                  setState(() {
                    indicatorColor = AppColors.mintSpark;
                    incomeLabelBackground = false;
                  });
                } else {
                  setState(() {
                    indicatorColor = AppColors.peachyCoral;
                    incomeLabelBackground = true;
                  });
                }
              },
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
              indicatorWeight: 0,
              dividerHeight: 0,
              indicatorSize: .tab,
              indicator: BoxDecoration(
                color: indicatorColor,
                borderRadius: BorderRadius.circular(14),
              ),
              labelPadding: const EdgeInsets.symmetric(horizontal: 10),
              labelColor: AppColors.midnightPlum,
              unselectedLabelColor: AppColors.mutedCloud,
              labelStyle: TextTheme.of(context).labelLarge
                  ?.copyWith(fontWeight: .bold),
              tabs: [
                Tab(
                  child: Container(
                    height: 50,
                    width: 200,
                    alignment: .center,
                    decoration: BoxDecoration(
                      color: !incomeLabelBackground
                          ? AppColors.raisedPlum
                          : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text('💳 Gasto'),
                  ),
                ),
                Tab(
                  child: Container(
                    height: 50,
                    width: 200,
                    alignment: .center,
                    decoration: BoxDecoration(
                      color: incomeLabelBackground
                          ? AppColors.raisedPlum
                          : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text('💚 Ingreso'),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height > 700 ? 130 : 110,
              child: TabBarView(
                children: [
                  Column(
                    children: [
                      DropdownMenuFormField<String>(
                        controller: categoryTextController,
                        hintText:
                            isEdit &&
                                widget.baseTransaction!.category.isNotEmpty
                            ? widget.baseTransaction!.category
                            : 'Categoria (Opcional)',
                        textStyle: TextTheme.of(context).bodySmall
                            ?.copyWith(color: AppColors.cottonCloud),
                        inputDecorationTheme: InputDecorationTheme(
                          enabledBorder: enabledBorder,
                          focusedBorder: focusedBorder,
                          filled: true,
                          fillColor: AppColors.raisedPlum,
                          hintStyle: TextTheme.of(context).bodySmall
                              ?.copyWith(color: slateColor),
                        ),
                        width: .maxFinite,
                        showTrailingIcon: false,
                        selectOnly: true,
                        dropdownMenuEntries: List.generate(
                          _userController.getLoggedUser()!.categories.length,
                          (index) {
                            String categoryName = _userController
                                .getLoggedUser()!
                                .categories
                                .keys
                                .elementAt(index);
                            return DropdownMenuEntry(
                              value: categoryName,
                              leadingIcon: Text(
                                _userController
                                        .getLoggedUser()
                                        ?.categories[categoryName]
                                        ?.icon ??
                                    '',
                              ),
                              label: categoryName,
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 10),
                      TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.peachyCoral,
                          foregroundColor: AppColors.midnightPlum,
                          fixedSize: const Size(.maxFinite, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(14),
                          ),
                        ),
                        onPressed: () {
                          registerTransaction(isExpense: true);
                        },
                        child: Text(
                          isEdit ? 'Guardar cambios' : 'Registrar gasto',
                          style: TextTheme.of(context).labelLarge?.copyWith(
                            fontWeight: .bold,
                            color: AppColors.midnightPlum,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.mintSpark,
                          foregroundColor: AppColors.midnightPlum,
                          fixedSize: const Size(.maxFinite, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: .circular(14),
                          ),
                        ),
                        onPressed: () {
                          registerTransaction(isExpense: false);
                        },
                        child: Text(
                          isEdit ? 'Guardar cambios' : 'Registrar ingreso',
                          style: TextTheme.of(context).labelLarge?.copyWith(
                            fontWeight: .bold,
                            color: AppColors.midnightPlum,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
