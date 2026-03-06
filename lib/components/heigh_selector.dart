import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_color.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatelessWidget {
  final double height;
  final Function(double) onHeightChanged;

  const HeightSelector({
    super.key,
    required this.height,
    required this.onHeightChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            children: [
              Text("ALTURA", style: TextStyles.bodyText),
              Text(
                "${height.toStringAsFixed(0)} cm",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: height,
                onChanged: (newHeight) {
                  onHeightChanged(newHeight);
                },
                min: 150,
                max: 220,
                divisions: 70,
                label: "$height",
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
