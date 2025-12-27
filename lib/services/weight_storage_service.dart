import 'package:shared_preferences/shared_preferences.dart';

class WeightStorageService {
  static const String _currentWeightKey = 'current_weight';
  static const String _targetWeightKey = 'target_weight';
  static const String _weightHistoryKey = 'weight_history';

  // Save current weight
  Future<void> saveCurrentWeight(double weight) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_currentWeightKey, weight);
  }

  // Save target weight
  Future<void> saveTargetWeight(double weight) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_targetWeightKey, weight);
  }

  // Get current weight
  Future<double?> getCurrentWeight() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_currentWeightKey);
  }

  // Get target weight
  Future<double?> getTargetWeight() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_targetWeightKey);
  }

  // Calculate progress percentage
  Future<double> getProgressPercentage() async {
    final current = await getCurrentWeight();
    final target = await getTargetWeight();
    
    if (current == null || target == null || current == target) {
      return 0.0;
    }
    
    // Assuming weight loss goal (current > target)
    // If weight gain goal would be handled differently
    if (current > target) {
      final total = current - target;
      final remaining = current - target;
      return ((total - remaining) / total * 100).clamp(0.0, 100.0);
    } else {
      // Weight gain scenario
      final total = target - current;
      final gained = target - current;
      return ((gained / total) * 100).clamp(0.0, 100.0);
    }
  }

  // Check if weights are set
  Future<bool> hasWeights() async {
    final current = await getCurrentWeight();
    final target = await getTargetWeight();
    return current != null && target != null;
  }

  // Clear all weight data
  Future<void> clearWeights() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentWeightKey);
    await prefs.remove(_targetWeightKey);
  }
}
