import 'package:bank_application/Modules/Home%20Module/ViewModels/bank_operation.dart';
import 'package:bank_application/Modules/Home%20Module/ViewModels/client_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'Modules/Login Module/login_or_register.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ClientViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => BankOperationsViewModel(),
        ),
      ],
      child: const MaterialApp(
          debugShowCheckedModeBanner: false, home: LoginOrRegisterScreen()),
    );
  }
}
