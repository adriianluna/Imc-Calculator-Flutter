import 'package:flutter/material.dart';
import 'package:imc_calculator/components/calculator_button.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/heigh_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  String? selectedGender;
  double selectedHeight = 170;
  int selectedAge = 20;
  int selectedWeight = 80;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(
          selectedGender: selectedGender,
          onGenderChanged: (gender) {
            setState(() {
              selectedGender = gender;
            });
          },
        ),
        HeightSelector(
          height: selectedHeight,
          onHeightChanged: (newHeight) {
            setState(() {
              selectedHeight = newHeight;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: NumberSelector(
                  title: "EDAD",
                  value: selectedAge,
                  onDecrement: () {
                    setState(() {
                      selectedAge--;
                    });
                  },
                  onIncrement: () {
                    setState(() {
                      selectedAge++;
                    });
                  },
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: NumberSelector(
                  title: "PESO",
                  value: selectedWeight,
                  onDecrement: () {
                    setState(() {
                      selectedWeight--;
                    });
                  },
                  onIncrement: () {
                    setState(() {
                      selectedWeight++;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        Calculator(
          selectedGender: selectedGender,
          selectedHeight: selectedHeight,
          selectedWeight: selectedWeight,
          selectedAge: selectedAge,
        ),
      ],
    );
  }
}
