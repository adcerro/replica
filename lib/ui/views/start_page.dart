import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:loggy/loggy.dart';
import '../../../ui/controllers/transaction_controller.dart';
import '../../../ui/controllers/user_controller.dart';
import '../../../ui/widgets/custom_text_field.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_background.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});
  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  bool register = Get.arguments['register'];
  final UserController _userController = Get.find();
  final TransactionController _transactionController = Get.find();

  AnimatedToggleSwitch<bool> registerLoginToggle(BuildContext context) {
    TextStyle? optionTextStyle = TextTheme.of(context).labelSmall?.copyWith(
      fontWeight: FontWeight.w600,
      fontSize: 13,
      color: AppColors.cottonCloud.withValues(alpha: 0.8),
    );
    return AnimatedToggleSwitch<bool>.size(
      current: register,
      values: const [true, false],
      indicatorSize: const Size.fromWidth(190),
      height: 60,
      style: ToggleStyle(
        borderColor: Colors.transparent,
        backgroundColor: AppColors.cottonCloud.withValues(alpha: 0.08),
        indicatorColor: AppColors.cottonCloud.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(12),
        indicatorBorderRadius: BorderRadius.circular(12),
      ),
      iconList: [
        Container(
          padding: EdgeInsets.only(left: 30, right: 30),
          child: Text('Crear cuenta', style: optionTextStyle),
        ),
        Container(
          padding: EdgeInsets.only(left: 30, right: 30),
          child: Text('Ingresar', style: optionTextStyle),
        ),
      ],
      onChanged: (value) {
        setState(() {
          register = value;
        });
      },
    );
  }

  Future<void> guestLogin() async {
    if (await _userController.logUser(
          email: 'guest@user',
          password: 'guestpass',
        ) !=
        null) {
      await _transactionController.getUserTransactions(userEmail: 'guest@user');
      logInfo('Logged in as local user');
      Get.offAllNamed('/user');
    } else {
      Get.toNamed('/income');
    }
  }

  TextButton returnButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        Get.back();
      },
      child: Text(
        '← Volver',
        style: TextTheme.of(
          context,
        ).bodySmall?.copyWith(color: AppColors.cottonCloud.withValues(alpha: 0.7)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.midnightPlum,
      body: GradientBackground(
        child: Center(
          child: SizedBox(
            width: 360,
            child: ListView(
              padding: .only(top: 25),
              children: register
                  ? registerScreen(context)
                  : loginScreen(context)
            ),
          ),
        ),
      ),
    );
  }

  bool acceptTerms = false;

  List<Widget> registerScreen(BuildContext context) {
    final underlinedStyle = TextStyle(
      color: AppColors.cottonCloud.withValues(alpha: 0.85),
      decoration: TextDecoration.underline,
      decorationColor: AppColors.cottonCloud,
      decorationThickness: 2,
    );
    final buttonStyle = ElevatedButton.styleFrom(
      fixedSize: const Size(360, 50),
      backgroundColor: AppColors.blushBerry,
      foregroundColor: AppColors.midnightPlum,
      disabledBackgroundColor: AppColors.cottonCloud.withValues(alpha: 0.35),
      disabledForegroundColor: AppColors.midnightPlum.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      textStyle: TextTheme.of(
        context,
      ).labelLarge?.copyWith(fontWeight: FontWeight(700), fontSize: 16),
    );
    return [
      Text(
        'Crea tu espacio',
        style: TextTheme.of(context).titleLarge?.copyWith(
          color: AppColors.cottonCloud,
          fontWeight: FontWeight.w700,
          fontSize: 26,
        ),
        textAlign: TextAlign.center,
      ),
      Text(
        'Tu historial financiero, guardado y seguro',
        style: TextTheme.of(context).bodyLarge?.copyWith(
          color: AppColors.cottonCloud.withValues(alpha: 0.75),
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 10),
      registerLoginToggle(context),
      const SizedBox(height: 10),
      Form(
        child: Column(
          spacing: 12,
          children: [
            CustomTextField(hintText: 'tu@email.com'),
            CustomTextField(hintText: 'Contraseña'),
            CustomTextField(hintText: 'Confirmar contraseña'),
            Row(
              children: [
                Checkbox(
                  activeColor: AppColors.blushBerry,
                  checkColor: AppColors.midnightPlum,
                  side: BorderSide(
                    color: AppColors.cottonCloud.withValues(alpha: 0.4),
                  ),
                  value: acceptTerms,
                  onChanged: (value) {
                    setState(() {
                      acceptTerms = !acceptTerms;
                    });
                  },
                ),
                Expanded(
                  child: Text.rich(
                    style: TextTheme.of(context).bodySmall?.copyWith(
                      color: AppColors.cottonCloud.withValues(alpha: 0.65),
                    ),
                    TextSpan(
                      text: 'He leído y acepto la ',
                      children: [
                        TextSpan(
                          text: 'política de privacidad',
                          style: underlinedStyle,
                        ),
                        TextSpan(text: ' y los '),
                        TextSpan(
                          text: 'términos y condiciones',
                          style: underlinedStyle,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: buttonStyle,
              onPressed: acceptTerms
                  ? () {
                      Get.showSnackbar(
                        GetSnackBar(
                          title: ':(',
                          message: 'No Implementado',
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  : null,
              child: Text('Crear cuenta →'),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Divider(
                    color: AppColors.cottonCloud.withValues(alpha: 0.15),
                  ),
                ),
                Text(
                  'o',
                  style: TextStyle(
                    color: AppColors.cottonCloud.withValues(alpha: 0.65),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: AppColors.cottonCloud.withValues(alpha: 0.15),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: buttonStyle,
              onPressed: acceptTerms
                  ? () {
                      Get.showSnackbar(
                        GetSnackBar(
                          title: ':(',
                          message: 'No Implementado',
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  : null,
              child: Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(FontAwesomeIcons.google),
                  Text('Continuar con Google'),
                ],
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: guestLogin,
              child: Text(
                'Continuar sin cuenta',
                style: TextTheme.of(context).bodySmall?.copyWith(
                  color: AppColors.cottonCloud.withValues(alpha: 0.7),
                ),
              ),
            ),
            Text(
              'Solo se guarda en este dispositivo',
              style: TextTheme.of(context).bodySmall?.copyWith(
                color: AppColors.cottonCloud.withValues(alpha: 0.5),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
      returnButton(context),
    ];
  }

  List<Widget> loginScreen(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      fixedSize: const Size(360, 50),
      backgroundColor: AppColors.blushBerry,
      foregroundColor: AppColors.midnightPlum,
      disabledBackgroundColor: AppColors.cottonCloud.withValues(alpha: 0.35),
      disabledForegroundColor: AppColors.midnightPlum.withValues(alpha: 0.7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),
      textStyle: TextTheme.of(
        context,
      ).labelLarge?.copyWith(fontWeight: FontWeight(700), fontSize: 16),
    );
    final underlinedStyle = TextStyle(
      color: AppColors.cottonCloud.withValues(alpha: 0.55),
      decoration: TextDecoration.underline,
      decorationColor: AppColors.cottonCloud.withValues(alpha: 0.55),
      decorationThickness: 2,
    );
    return [
      Text(
        'Bienvenido de vuelta',
        style: TextTheme.of(context).titleLarge?.copyWith(
          color: AppColors.cottonCloud,
          fontWeight: FontWeight.w700,
          fontSize: 26,
        ),
        textAlign: TextAlign.center,
      ),
      Text(
        'Ingresa para ver tus finanzas',
        style: TextTheme.of(context).bodyLarge?.copyWith(
          color: AppColors.cottonCloud.withValues(alpha: 0.75),
          fontSize: 13,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 10),
      registerLoginToggle(context),
      const SizedBox(height: 10),
      Form(
        child: Column(
          spacing: 12,
          children: [
            CustomTextField(hintText: 'tu@email.com'),
            CustomTextField(hintText: 'Contraseña'),
            ElevatedButton(
              style: buttonStyle,
              onPressed: () {
                Get.showSnackbar(
                  GetSnackBar(
                    title: ':(',
                    message: 'No Implementado',
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text('Ingresar →'),
            ),
            TextButton(
              onPressed: () {
                Get.showSnackbar(
                  GetSnackBar(
                    title: ':(',
                    message: 'No Implementado',
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Text(
                '¿Olvidaste tu contraseña?',
                style: TextTheme.of(context).bodySmall?.copyWith(
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.cottonCloud.withValues(alpha: 0.5),
                  color: AppColors.cottonCloud.withValues(alpha: 0.75),
                ),
              ),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Divider(
                    color: AppColors.cottonCloud.withValues(alpha: 0.15),
                  ),
                ),
                Text(
                  'o',
                  style: TextStyle(
                    color: AppColors.cottonCloud.withValues(alpha: 0.65),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: AppColors.cottonCloud.withValues(alpha: 0.15),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              style: buttonStyle,
              onPressed: () {
                Get.showSnackbar(
                  GetSnackBar(
                    title: ':(',
                    message: 'No Implementado',
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Row(
                spacing: 5,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FaIcon(FontAwesomeIcons.google),
                  Text('Continuar con Google'),
                ],
              ),
            ),
            TextButton(
              onPressed: guestLogin,
              child: Text(
                'Continuar sin cuenta',
                style: TextTheme.of(context).bodySmall?.copyWith(
                  color: AppColors.cottonCloud.withValues(alpha: 0.7),
                ),
              ),
            ),
            Text(
              'Solo se guarda en este dispositivo',
              style: TextTheme.of(context).bodySmall?.copyWith(
                color: AppColors.cottonCloud.withValues(alpha: 0.5),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
      returnButton(context),
      Text.rich(
        textAlign: TextAlign.center,
        style: TextTheme.of(context).bodySmall?.copyWith(
          color: AppColors.cottonCloud.withValues(alpha: 0.5),
          fontSize: 10,
        ),
        TextSpan(
          text: 'Al usar Intranquilo aceptas nuestros ',
          children: [
            TextSpan(text: 'Términos', style: underlinedStyle),
            TextSpan(text: ' y nuestra '),
            TextSpan(text: 'Política de Privacidad', style: underlinedStyle),
          ],
        ),
      ),
    ];
  }
}
