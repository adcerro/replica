import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:loggy/loggy.dart';
import 'package:intranquilo/data/datasources/local/i_transaction_local_datasource.dart';
import 'package:intranquilo/data/datasources/local/i_user_local_datasource.dart';
import 'package:intranquilo/data/datasources/local/transaction_local_datasource.dart';
import 'package:intranquilo/data/datasources/local/user_local_datasource.dart';
import 'package:intranquilo/data/repositories/transaction_repository.dart';
import 'package:intranquilo/data/repositories/user_repository.dart';
import 'package:intranquilo/domain/entities/transaction.dart';
import 'package:intranquilo/domain/entities/user.dart';
import 'package:intranquilo/domain/repositories/i_transaction_repository.dart';
import 'package:intranquilo/domain/repositories/i_user_repository.dart';
import 'package:intranquilo/hive/hive_registrar.g.dart';
import 'package:intranquilo/ui/controllers/transaction_controller.dart';
import 'package:intranquilo/ui/controllers/user_controller.dart';
import 'package:intranquilo/ui/theme/app_colors.dart';
import 'package:intranquilo/ui/theme/app_theme.dart';
import 'package:intranquilo/ui/views/welcome_pages/budget_page.dart';
import 'package:intranquilo/ui/views/welcome_pages/confirmation_page.dart';
import 'package:intranquilo/ui/views/welcome_pages/income_page.dart';
import 'package:intranquilo/ui/views/start_page.dart';
import 'package:intranquilo/ui/views/user_pages.dart';
import 'package:intranquilo/ui/views/welcome_pages/welcome_info_page.dart';
import 'package:intranquilo/ui/views/welcome_pages/welcome_page.dart';

void main() async {
  Loggy.initLoggy(logPrinter: const PrettyPrinter(showColors: true));
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapters();

  // Remove these lines to keep the created users.
  //await Hive.deleteBoxFromDisk('users');
  //await Hive.deleteBoxFromDisk('transactions');

  await Hive.openBox('settings');
  await Hive.openBox<User>('users');
  await Hive.openBox<Transaction>('transactions');
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.twilightPlum,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  //Users
  Get.put<IUserLocalDataSource>(UserLocalDataSource());
  Get.put<IUserRepository>(UserRepository(userLocalDataSource: Get.find()));
  Get.put(UserController(userUseCase: Get.find()));

  //Transactions
  Get.put<ITransactionLocalDatasource>(TransactionLocalDatasource());
  Get.put<ITransactionRepository>(
    TransactionRepository(transactionLocalDataSource: Get.find()),
  );
  Get.put(TransactionController(transactionUseCase: Get.find()));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      debugShowCheckedModeBanner: false,
      title: 'Intranquilo',
      themeMode: .dark,
      builder: (context, child) => Theme(
        data: AppTheme.dark,
        child: child ?? const SizedBox.shrink(),
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => WelcomePage()),
        GetPage(name: '/welcome_info', page: () => WelcomeInfoPage()),
        GetPage(name: '/start', page: () => StartPage()),
        GetPage(name: '/income', page: () => IncomePage()),
        GetPage(name: '/budget', page: () => BudgetPage()),
        GetPage(name: '/confirm', page: () => ConfirmationPage()),
        GetPage(name: '/user', page: () => UserPages()),
      ],
    );
  }
}
