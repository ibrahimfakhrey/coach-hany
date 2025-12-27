import 'package:flutter/material.dart';
import '../utils/constants.dart';

class WeightEntryDialog extends StatefulWidget {
  final double? currentWeight;
  final double? targetWeight;

  const WeightEntryDialog({
    super.key,
    this.currentWeight,
    this.targetWeight,
  });

  @override
  State<WeightEntryDialog> createState() => _WeightEntryDialogState();
}

class _WeightEntryDialogState extends State<WeightEntryDialog> {
  late TextEditingController _currentController;
  late TextEditingController _targetController;

  @override
  void initState() {
    super.initState();
    _currentController = TextEditingController(
      text: widget.currentWeight?.toString() ?? '',
    );
    _targetController = TextEditingController(
      text: widget.targetWeight?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _currentController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: const Text(
        AppStrings.enterWeights,
        textAlign: TextAlign.right,
        style: TextStyle(
          color: AppColors.darkTeal,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _currentController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              labelText: AppStrings.currentWeight,
              suffixText: AppStrings.kg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _targetController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              labelText: AppStrings.targetWeight,
              suffixText: AppStrings.kg,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            AppStrings.cancel,
            style: TextStyle(color: AppColors.deepGreen),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            final current = double.tryParse(_currentController.text);
            final target = double.tryParse(_targetController.text);
            if (current != null && target != null) {
              Navigator.pop(context, {'current': current, 'target': target});
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryTeal,
          ),
          child: const Text(
            AppStrings.save,
            style: TextStyle(color: AppColors.white),
          ),
        ),
      ],
    );
  }
}
