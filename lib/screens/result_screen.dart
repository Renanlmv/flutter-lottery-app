import 'dart:math';

import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int amount;
  final List<int> numbers;

  ResultScreen({super.key, required this.amount})
    : numbers = (List.generate(
        60,
        (index) => index + 1,
      )..shuffle(Random())).take(amount).toList()..sort();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Números sorteados")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true, // ocupa somente o espaco necessario
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // quantidade de colunas
                  crossAxisSpacing: 12, // espaco entre as colunas
                  mainAxisSpacing: 12, // espaco entre as linhas
                ),
                itemCount: numbers.length,
                itemBuilder: (context, index) {
                  final number = numbers[index];
                  return Center(child: Text(number.toString()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
