import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lotteryapp/navigation/routes.dart';

class NumberAmountScreen extends StatefulWidget {
  const NumberAmountScreen({super.key});

  @override
  State<NumberAmountScreen> createState() => _NumberAmountScreenState();
}

class _NumberAmountScreenState extends State<NumberAmountScreen> {

  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  void _generateNumbers() {
    final input = _controller.text.trim();
    final amount = int.tryParse(input);

    if (amount == null || amount < 1 || amount > 15) {
      setState(() {
        _errorText = 'Digite um número entre 1 e 15';
      });
      return;
    }

    setState(() {
      _errorText = null;
    });
    Navigator.pushNamed(context, Routes.result, arguments: amount);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gerador de Loteria")),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Text(
              //   "Gerador de Loteria",
              //   style: Theme.of(context).textTheme.headlineMedium,
              // ),
              TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onSubmitted: (_) => _generateNumbers(),
                decoration: InputDecoration(
                  labelText: 'Quantos números deseja gerar? (1 a 15)',
                  errorText: _errorText,
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.pin_outlined),
                ),
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _generateNumbers,
                  child: Text("Gerar números"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
