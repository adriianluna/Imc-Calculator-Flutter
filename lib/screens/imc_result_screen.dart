import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_color.dart';

class ImcResultScreen extends StatelessWidget {
  final double imc;
  final String gender;
  final int age;

  const ImcResultScreen({
    super.key,
    required this.imc,
    required this.gender,
    required this.age,
  });

  String _getCategory() {
    if (imc < 18.5) return "Bajo peso";
    if (imc < 25) return "Peso normal";
    if (imc < 30) return "Sobrepeso";
    if (imc < 35) return "Obesidad grado I";
    if (imc < 40) return "Obesidad grado II";
    return "Obesidad grado III";
  }

  Color _getCategoryColor() {
    if (imc < 18.5) return Colors.lightBlue;
    if (imc < 25) return Colors.green;
    if (imc < 30) return Colors.orange;
    if (imc < 35) return Colors.deepOrange;
    if (imc < 40) return Colors.red;
    return Colors.red.shade900;
  }

  String _getDescription() {
    if (imc < 18.5) {
      return "Tu IMC indica que estás por debajo del peso recomendado. Consulta con un profesional de salud para recibir orientación nutricional.";
    }
    if (imc < 25) {
      return "¡Felicidades! Tu IMC está dentro del rango saludable. Mantén tus hábitos de alimentación y ejercicio.";
    }
    if (imc < 30) {
      return "Tu IMC indica sobrepeso. Considera mejorar tu alimentación y aumentar la actividad física.";
    }
    return "Tu IMC indica obesidad. Te recomendamos consultar con un profesional de salud para un plan personalizado.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Resultado IMC"),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _getCategory().toUpperCase(),
                style: TextStyle(
                  color: _getCategoryColor(),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                imc.toStringAsFixed(1),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "IMC",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 22,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Género: $gender  •  Edad: $age años",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  _getDescription(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),
              SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: FloatingActionButton.extended(
                  heroTag: "back_button",
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  backgroundColor: AppColors.primary,
                  label: Text(
                    'Volver a calcular',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
