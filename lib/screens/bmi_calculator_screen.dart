import 'package:flutter/material.dart';
import 'dart:math';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({super.key});

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  
  double? _bmi;
  String _category = '';
  String _advice = '';
  Color _categoryColor = AppColors.primaryTeal;

  // WHO BMI Classification Source
  static const String _whoSourceUrl = 'https://www.who.int/europe/news-room/fact-sheets/item/a-healthy-lifestyle---who-recommendations';

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _calculateBMI() {
    final height = double.tryParse(_heightController.text);
    final weight = double.tryParse(_weightController.text);

    if (height == null || weight == null || height <= 0 || weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'الرجاء إدخال قيم صحيحة للطول والوزن',
            textAlign: TextAlign.right,
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // BMI = weight (kg) / height (m)²
    final heightInMeters = height / 100;
    final bmi = weight / pow(heightInMeters, 2);

    setState(() {
      _bmi = bmi;
      _setBMICategory(bmi);
    });
  }

  void _setBMICategory(double bmi) {
    if (bmi < 18.5) {
      _category = 'نقص في الوزن';
      _categoryColor = Colors.blue;
      _advice = 'يُنصح بزيادة السعرات الحرارية وتناول وجبات غنية بالبروتين والكربوهيدرات الصحية. مارس تمارين المقاومة لبناء العضلات.';
    } else if (bmi < 25) {
      _category = 'وزن طبيعي';
      _categoryColor = AppColors.primaryTeal;
      _advice = 'ممتاز! حافظ على نمط حياتك الصحي الحالي. استمر في ممارسة الرياضة بانتظام وتناول طعام متوازن.';
    } else if (bmi < 30) {
      _category = 'زيادة في الوزن';
      _categoryColor = Colors.orange;
      _advice = 'يُنصح بتقليل السعرات الحرارية وزيادة النشاط البدني. ركز على الخضروات والبروتين وقلل من السكريات والدهون.';
    } else if (bmi < 35) {
      _category = 'سمنة درجة أولى';
      _categoryColor = Colors.deepOrange;
      _advice = 'من المهم البدء ببرنامج غذائي صحي مع ممارسة الرياضة يومياً. استشر طبيباً أو مختصاً بالتغذية.';
    } else if (bmi < 40) {
      _category = 'سمنة درجة ثانية';
      _categoryColor = AppColors.error;
      _advice = 'يُنصح بشدة بمراجعة طبيب متخصص. قد تحتاج لبرنامج علاجي شامل يتضمن نظاماً غذائياً ورياضياً مكثفاً.';
    } else {
      _category = 'سمنة مفرطة';
      _categoryColor = Colors.red.shade900;
      _advice = 'من الضروري استشارة طبيب متخصص فوراً. السمنة المفرطة تزيد خطر الإصابة بأمراض خطيرة.';
    }
  }

  void _reset() {
    setState(() {
      _heightController.clear();
      _weightController.clear();
      _bmi = null;
      _category = '';
      _advice = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkTeal,
        elevation: 0,
        title: const Text(
          'حاسبة كتلة الجسم BMI',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Medical Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.goldAccent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.goldAccent.withOpacity(0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        'تنويه طبي',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkTeal,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.medical_information_outlined, color: AppColors.goldAccent, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'هذه الحاسبة للأغراض التعليمية فقط ولا تُعد بديلاً عن الاستشارة الطبية. يُرجى استشارة طبيب للحصول على تقييم صحي شامل.',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.deepGreen,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Info card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.softTeal.withOpacity(0.5), AppColors.lightMint.withOpacity(0.3)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      'مؤشر كتلة الجسم (BMI) هو مقياس للعلاقة بين الوزن والطول، ويستخدم لتقييم ما إذا كان وزنك صحياً.',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: AppColors.deepGreen,
                        height: 1.6,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primaryTeal,
                    size: 28,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Input fields
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.deepGreen.withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Height input
                  _buildInputField(
                    controller: _heightController,
                    label: 'الطول (سم)',
                    hint: 'مثال: 175',
                    icon: Icons.height,
                  ),
                  const SizedBox(height: 20),
                  // Weight input
                  _buildInputField(
                    controller: _weightController,
                    label: 'الوزن (كجم)',
                    hint: 'مثال: 70',
                    icon: Icons.monitor_weight_outlined,
                  ),
                  const SizedBox(height: 24),
                  // Calculate button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _calculateBMI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryTeal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'احسب',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.calculate, color: AppColors.white),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Results
            if (_bmi != null) ...[
              const SizedBox(height: 24),
              // BMI Result card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_categoryColor.withOpacity(0.8), _categoryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _categoryColor.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'مؤشر كتلة جسمك',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _bmi!.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _category,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Advice card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.softTeal.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.softTeal),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'النصيحة',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkTeal,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.lightbulb_outline, color: AppColors.goldAccent),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _advice,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.deepGreen,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Reset button
              TextButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.refresh, color: AppColors.deepGreen),
                label: const Text(
                  'إعادة الحساب',
                  style: TextStyle(color: AppColors.deepGreen),
                ),
              ),
            ],
            const SizedBox(height: 24),
            // BMI Categories reference
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.deepGreen.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // WHO Source link
                      GestureDetector(
                        onTap: () => _launchUrl(_whoSourceUrl),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.softTeal.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.open_in_new,
                                size: 14,
                                color: AppColors.primaryTeal,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'المصدر: WHO',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primaryTeal,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Text(
                        'تصنيفات مؤشر كتلة الجسم',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkTeal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryRow('أقل من 18.5', 'نقص في الوزن', Colors.blue),
                  _buildCategoryRow('18.5 - 24.9', 'وزن طبيعي', AppColors.primaryTeal),
                  _buildCategoryRow('25 - 29.9', 'زيادة في الوزن', Colors.orange),
                  _buildCategoryRow('30 - 34.9', 'سمنة درجة أولى', Colors.deepOrange),
                  _buildCategoryRow('35 - 39.9', 'سمنة درجة ثانية', AppColors.error),
                  _buildCategoryRow('40 فأكثر', 'سمنة مفرطة', Colors.red.shade900),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkTeal,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.deepGreen.withOpacity(0.4)),
            prefixIcon: Icon(icon, color: AppColors.primaryTeal),
            filled: true,
            fillColor: AppColors.softTeal.withOpacity(0.2),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primaryTeal, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryRow(String range, String category, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            range,
            style: TextStyle(
              color: AppColors.deepGreen.withOpacity(0.7),
              fontSize: 13,
            ),
          ),
          const Spacer(),
          Text(
            category,
            style: const TextStyle(
              color: AppColors.darkTeal,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
