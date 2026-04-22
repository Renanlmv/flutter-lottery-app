import 'package:flutter/material.dart';
import 'package:lotteryapp/navigation/routes.dart';
import 'package:lotteryapp/screens/number_amount_screen.dart';
import 'package:lotteryapp/screens/result_screen.dart';

void main() {
  runApp(const LotteryApp());
}

class LotteryApp extends StatelessWidget {
  const LotteryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lottery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF5C6BC0),
      ),
      initialRoute: Routes.input,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case Routes.input:
            return MaterialPageRoute(builder: (_) => NumberAmountScreen());
          case Routes.result:
            final amount = settings.arguments as int? ?? 6;
            return MaterialPageRoute(
              builder: (_) => ResultScreen(amount: amount),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => Center(child: Text("Tela não encontrada")),
            );
        }
      },
    );
  }
}
