import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_color.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';

class Calculator extends StatelessWidget {
  final String? selectedGender;
  final double selectedHeight;
  final int selectedWeight;
  final int selectedAge;

  const Calculator({
    super.key,
    required this.selectedGender,
    required this.selectedHeight,
    required this.selectedWeight,
    required this.selectedAge,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FloatingActionButton.extended(
              heroTag: "calculator_button",
              onPressed: () {
                if (selectedGender == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Por favor selecciona un género"),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                // Cálculo del IMC: peso (kg) / altura (m)^2
                double heightInMeters = selectedHeight / 100;
                double imc = selectedWeight / (heightInMeters * heightInMeters);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ImcResultScreen(
                      imc: imc,
                      gender: selectedGender!,
                      age: selectedAge,
                    ),
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              label: Text(
                'Calcular',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
