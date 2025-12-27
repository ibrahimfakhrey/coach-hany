import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';
import '../utils/constants.dart';
import '../services/weight_storage_service.dart';
import 'weight_entry_dialog.dart';

class GoalProgressCard extends StatefulWidget {
  const GoalProgressCard({super.key});

  @override
  State<GoalProgressCard> createState() => _GoalProgressCardState();
}

class _GoalProgressCardState extends State<GoalProgressCard> {
  final WeightStorageService _weightService = WeightStorageService();
  double? currentWeight;
  double? targetWeight;
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
    _loadWeights();
  }

  Future<void> _loadWeights() async {
    final current = await _weightService.getCurrentWeight();
    final target = await _weightService.getTargetWeight();
    final prog = await _weightService.getProgressPercentage();
    
    if (mounted) {
      setState(() {
        currentWeight = current;
        targetWeight = target;
        progress = prog;
      });
    }
  }

  Future<void> _showWeightDialog() async {
    final result = await showDialog<Map<String, double>>(
      context: context,
      builder: (context) => WeightEntryDialog(
        currentWeight: currentWeight,
        targetWeight: targetWeight,
      ),
    );

    if (result != null) {
      await _weightService.saveCurrentWeight(result['current']!);
      await _weightService.saveTargetWeight(result['target']!);
      await _loadWeights();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final hasWeights = currentWeight != null && targetWeight != null;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightMint.withOpacity(0.3),
            AppColors.softTeal.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.softTeal.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _showWeightDialog,
                    icon: const Icon(Icons.edit, color: AppColors.primaryTeal, size: 26),
                  ),
                  Text(
                    loc.goalProgress,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkTeal,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (hasWeights) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildWeightInfo(
                      loc.targetWeight,
                      '${targetWeight!.toStringAsFixed(1)} ${loc.kg}',
                    ),
                    _buildWeightInfo(
                      loc.currentWeight,
                      '${currentWeight!.toStringAsFixed(1)} ${loc.kg}',
                    ),
                  ],
                ),
              ] else ...[
                Center(
                  child: TextButton.icon(
                    onPressed: _showWeightDialog,
                    icon: const Icon(Icons.add_circle_outline),
                    label: Text(loc.enterWeights),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primaryTeal,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeightInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.deepGreen.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTextStyles.labelMedium,
        ),
      ],
    );
  }
}
