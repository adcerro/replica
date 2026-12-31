import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:intranquilo/ui/controllers/transaction_controller.dart';
import 'package:loggy/loggy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../ui/controllers/user_controller.dart';
import '../../../ui/widgets/u_info_page_widgets/data_expansion_tile.dart';
import '../../../ui/widgets/u_info_page_widgets/legal_expansion_tile.dart';
import '../../../ui/widgets/u_info_page_widgets/profile_expansion_tile.dart';
import '../../../ui/widgets/u_info_page_widgets/security_expansion_tile.dart';
import '../../../ui/widgets/u_info_page_widgets/settings_expansion_tile.dart';

import '../../domain/entities/user.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_background.dart';
import '../widgets/u_info_page_widgets/picture_expansion_tile.dart';

class UserInfoPage extends StatefulWidget {
  const UserInfoPage({super.key});
  @override
  State<UserInfoPage> createState() => _UserInfoPageState();
}

class _UserInfoPageState extends State<UserInfoPage> {
  final UserController _userController = Get.find();
  final TransactionController _transactionController = Get.find();
  bool editUser = false;
  @override
  Widget build(BuildContext context) {
    User? user = _userController.getLoggedUser();
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          collapsedHeight: 200,
          flexibleSpace: GradientBackground(
            child: Container(
              margin: EdgeInsets.fromLTRB(15, 16, 15, 25),
              child: Column(
                spacing: 10,
                mainAxisAlignment: .center,
                children: [
                  Container(
                    foregroundDecoration: ShapeDecoration(
                      shape: CircleBorder(
                        side: BorderSide(
                          width: 3,
                          color: AppColors.cottonCloud.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                    decoration: ShapeDecoration(
                      shape: CircleBorder(
                        side: BorderSide(
                          width: 3,
                          color: AppColors.cottonCloud.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                    clipBehavior: .antiAlias,
                    child: Image.asset('assets/intranquilo.jpeg', height: 50),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    user!.name!.capitalize ?? '',
                    style: TextTheme.of(context).titleMedium?.copyWith(
                      color: AppColors.cottonCloud,
                      fontWeight: .bold,
                    ),
                  ),
                  Text(
                    user.email,
                    style: TextTheme.of(context).titleSmall?.copyWith(
                      color: AppColors.cottonCloud.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 15)),
        SliverToBoxAdapter(
          child: ProfileExpansionTile(
            userName: user.name!.capitalize ?? '',
            userEmail: user.email,
            userPhone: '+57 --- --- ----',
            userCountry: 'Colombia',
            editMode: editUser,
            onEditClicked: () => setState(() => editUser = true),
            onCancelClicked: () => setState(() => editUser = false),
            onSaveClicked: (value) {
              setState(() {
                editUser = false;
              });
            },
          ),
        ),
        SliverToBoxAdapter(child: PictureExpansionTile()),
        SliverToBoxAdapter(child: SecurityExpansionTile()),
        SliverToBoxAdapter(
          child: DataExpansionTile(
            onDownload: () async {
              logInfo("Downloading CSV");
              Uint8List bytes = await _transactionController
                  .exportUserTransactions(
                    userEmail: _userController.getLoggedUser()!.email,
                  );
              await FilePicker.saveFile(fileName: "data.csv", bytes: bytes);
            },
            onImport: () async {
              logInfo("Awaiting  CSV");
              PlatformFile? file = await FilePicker.pickFile(
                type: FileType.custom,
                allowedExtensions: ['csv'],
              );
              logInfo("picked ${file?.name}");
              if (file != null) {
                _transactionController.importUserTransactions(
                  userEmail: _userController.getLoggedUser()!.email,
                  platformFile: file,
                );
              }
              return;
            },
            onDelete: () {
              showDialog(
                context: context,
                builder: ((context) => Dialog(
                  child: Padding(
                    padding: .all(10),
                    child: Column(
                      mainAxisAlignment: .center,
                      mainAxisSize: .min,
                      spacing: 10,
                      children: [
                        const Text(
                          "Está seguro de que quiere eliminar todos sus datos?",
                        ),
                        Row(
                          mainAxisAlignment: .spaceAround,
                          children: [
                            TextButton(child: Text("Si"), onPressed: () {}),
                            TextButton(
                              child: Text("No"),
                              onPressed: () => Get.back(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
              );
            },
          ),
        ),
        SliverToBoxAdapter(child: SettingsExpansionTile()),
        SliverToBoxAdapter(child: LegalExpansionTile()),
        const SliverToBoxAdapter(child: SizedBox(height: 15)),
        SliverToBoxAdapter(
          child: Padding(
            padding: .all(10),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.peachyCoral,
                foregroundColor: AppColors.midnightPlum,
                shape: RoundedRectangleBorder(borderRadius: .circular(12)),
              ),

              onPressed: () {},
              child: Text('Cerrar Sesión'),
            ),
          ),
        ),
      ],
    );
  }
}
