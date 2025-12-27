import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ExerciseLibraryScreen extends StatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  State<ExerciseLibraryScreen> createState() => _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState extends State<ExerciseLibraryScreen> {
  String _selectedCategory = 'الكل';

  static const List<String> _categories = [
    'الكل',
    'الصدر',
    'الظهر',
    'الأكتاف',
    'الذراعين',
    'الأرجل',
    'البطن',
    'كارديو',
  ];

  static const List<Map<String, String>> _exercises = [
    // Chest exercises
    {
      'name': 'بنش برس بالبار',
      'category': 'الصدر',
      'muscle': 'الصدر الأوسط',
      'equipment': 'بار + بنش مستوي',
      'description': 'استلقِ على البنش المستوي، أمسك البار بقبضة أوسع من الكتفين. أنزل البار ببطء حتى يلامس منتصف الصدر، ثم ارفعه للأعلى مع الزفير. حافظ على ظهرك مستقيماً وقدميك ثابتتين على الأرض.',
      'tips': 'لا تقفل مرفقيك تماماً في الأعلى. تنفس بانتظام.',
      'sets': '4 مجموعات × 8-12 تكرار',
    },
    {
      'name': 'بنش برس بالدمبل',
      'category': 'الصدر',
      'muscle': 'الصدر الكامل',
      'equipment': 'دمبلز + بنش مستوي',
      'description': 'استلقِ على البنش وأمسك دمبل في كل يد. ابدأ بالدمبلز فوق صدرك، أنزلهما ببطء حتى يصبح مرفقاك بزاوية 90 درجة، ثم ارفعهما للأعلى.',
      'tips': 'الدمبلز تسمح بمدى حركة أوسع من البار.',
      'sets': '4 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'تفتيح بالدمبل',
      'category': 'الصدر',
      'muscle': 'الصدر الخارجي',
      'equipment': 'دمبلز + بنش مستوي',
      'description': 'استلقِ على البنش وأمسك دمبل في كل يد فوق صدرك. افتح ذراعيك للجانبين مع ثني خفيف في المرفقين، ثم اجمعهما للأعلى كأنك تحتضن شجرة كبيرة.',
      'tips': 'ركز على الضغط في عضلات الصدر وليس الذراعين.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    {
      'name': 'ضغط علوي بالدمبل',
      'category': 'الصدر',
      'muscle': 'الصدر العلوي',
      'equipment': 'دمبلز + بنش مائل',
      'description': 'اضبط البنش على زاوية 30-45 درجة. أمسك الدمبلز وارفعهما للأعلى ثم أنزلهما ببطء حتى مستوى الصدر العلوي.',
      'tips': 'الزاوية المثالية 30-45 درجة لاستهداف الصدر العلوي.',
      'sets': '4 مجموعات × 10-12 تكرار',
    },
    // Back exercises
    {
      'name': 'سحب أمامي',
      'category': 'الظهر',
      'muscle': 'عضلات الظهر العريضة',
      'equipment': 'جهاز السحب',
      'description': 'اجلس على جهاز السحب وأمسك البار بقبضة واسعة. اسحب البار للأسفل حتى يصل لمستوى الذقن، مع الحفاظ على صدرك للأمام وظهرك مستقيماً.',
      'tips': 'ركز على سحب المرفقين للأسفل وليس اليدين.',
      'sets': '4 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'تجديف بالبار',
      'category': 'الظهر',
      'muscle': 'الظهر الأوسط',
      'equipment': 'بار',
      'description': 'قف مع ثني خفيف في الركبتين وانحنِ للأمام بزاوية 45 درجة. أمسك البار واسحبه نحو بطنك، ثم أنزله ببطء.',
      'tips': 'حافظ على ظهرك مستقيماً طوال الحركة.',
      'sets': '4 مجموعات × 8-10 تكرار',
    },
    {
      'name': 'تجديف بالدمبل',
      'category': 'الظهر',
      'muscle': 'الظهر الجانبي',
      'equipment': 'دمبل + بنش',
      'description': 'ضع ركبة ويد على البنش، وأمسك الدمبل باليد الأخرى. اسحب الدمبل نحو خصرك مع إبقاء المرفق قريباً من الجسم.',
      'tips': 'تمرين ممتاز لعزل كل جانب على حدة.',
      'sets': '3 مجموعات × 10-12 تكرار لكل جانب',
    },
    {
      'name': 'ديدلفت',
      'category': 'الظهر',
      'muscle': 'الظهر السفلي + الأرجل',
      'equipment': 'بار',
      'description': 'قف مع قدميك بعرض الكتفين، أمسك البار وارفعه بدفع الأرض بقدميك مع الحفاظ على ظهرك مستقيماً حتى تقف بشكل كامل.',
      'tips': 'هذا تمرين مركب ممتاز. ابدأ بوزن خفيف لإتقان الحركة.',
      'sets': '4 مجموعات × 6-8 تكرار',
    },
    // Shoulders exercises
    {
      'name': 'ضغط كتف بالدمبل',
      'category': 'الأكتاف',
      'muscle': 'الكتف الأمامي والأوسط',
      'equipment': 'دمبلز',
      'description': 'اجلس على بنش بظهر مستقيم، أمسك الدمبلز على مستوى الكتفين وارفعهما للأعلى حتى تستقيم ذراعاك، ثم أنزلهما ببطء.',
      'tips': 'لا تقفل المرفقين في الأعلى.',
      'sets': '4 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'رفرفة جانبية',
      'category': 'الأكتاف',
      'muscle': 'الكتف الأوسط',
      'equipment': 'دمبلز',
      'description': 'قف مع دمبل في كل يد. ارفع ذراعيك للجانبين حتى مستوى الكتفين مع ثني خفيف في المرفقين، ثم أنزلهما ببطء.',
      'tips': 'لا ترفع أعلى من مستوى الكتف. استخدم وزن خفيف.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    {
      'name': 'رفرفة أمامية',
      'category': 'الأكتاف',
      'muscle': 'الكتف الأمامي',
      'equipment': 'دمبلز',
      'description': 'قف مع دمبل في كل يد أمام فخذيك. ارفع ذراعاً واحدة للأمام حتى مستوى الكتف، أنزلها وكرر مع الذراع الأخرى.',
      'tips': 'يمكن رفع الذراعين معاً أو بالتناوب.',
      'sets': '3 مجموعات × 12 تكرار لكل ذراع',
    },
    {
      'name': 'رفرفة خلفية',
      'category': 'الأكتاف',
      'muscle': 'الكتف الخلفي',
      'equipment': 'دمبلز',
      'description': 'انحنِ للأمام مع ظهر مستقيم، أمسك الدمبلز وارفعهما للجانبين مع ثني خفيف في المرفقين.',
      'tips': 'ركز على الضغط في الكتف الخلفي.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    // Arms exercises
    {
      'name': 'بايسبس بالبار',
      'category': 'الذراعين',
      'muscle': 'البايسبس',
      'equipment': 'بار مستقيم أو منحني',
      'description': 'قف مع إمساك البار بقبضة سفلية (راحة اليد للأعلى). ارفع البار نحو كتفيك بثني المرفقين فقط، ثم أنزله ببطء.',
      'tips': 'ثبت مرفقيك بجانب جسمك ولا تحركهما.',
      'sets': '3 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'بايسبس بالدمبل',
      'category': 'الذراعين',
      'muscle': 'البايسبس',
      'equipment': 'دمبلز',
      'description': 'قف أو اجلس مع دمبل في كل يد. ارفع الدمبلز بالتناوب أو معاً مع لف المعصم للخارج أثناء الرفع.',
      'tips': 'اللف (Supination) يزيد من تفعيل البايسبس.',
      'sets': '3 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'ترايسبس بالحبل',
      'category': 'الذراعين',
      'muscle': 'الترايسبس',
      'equipment': 'جهاز الكيبل + حبل',
      'description': 'أمسك الحبل من جهاز الكيبل العلوي. ادفع للأسفل مع فتح الحبل في النهاية، ثم ارجع ببطء.',
      'tips': 'ثبت مرفقيك وحرك الساعدين فقط.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    {
      'name': 'تمديد ترايسبس بالدمبل',
      'category': 'الذراعين',
      'muscle': 'الترايسبس',
      'equipment': 'دمبل',
      'description': 'أمسك دمبل بكلتا يديك خلف رأسك. مد ذراعيك للأعلى ثم أنزل الدمبل خلف رأسك بثني المرفقين.',
      'tips': 'حافظ على مرفقيك ثابتين وقريبين من رأسك.',
      'sets': '3 مجموعات × 10-12 تكرار',
    },
    // Legs exercises
    {
      'name': 'سكوات بالبار',
      'category': 'الأرجل',
      'muscle': 'الفخذ الأمامي + المؤخرة',
      'equipment': 'بار + رف السكوات',
      'description': 'ضع البار على كتفيك الخلفيتين. انزل بثني الركبتين والوركين حتى يصبح فخذاك موازيين للأرض، ثم قف بدفع الأرض.',
      'tips': 'حافظ على ركبتيك في اتجاه أصابع قدميك.',
      'sets': '4 مجموعات × 8-12 تكرار',
    },
    {
      'name': 'ليج برس',
      'category': 'الأرجل',
      'muscle': 'الفخذ الكامل',
      'equipment': 'جهاز الليج برس',
      'description': 'اجلس على الجهاز وضع قدميك على المنصة. ادفع المنصة بمد ركبتيك ثم أنزلها ببطء.',
      'tips': 'لا تقفل ركبتيك تماماً. ضع قدميك أعلى لاستهداف المؤخرة أكثر.',
      'sets': '4 مجموعات × 10-12 تكرار',
    },
    {
      'name': 'لانجز',
      'category': 'الأرجل',
      'muscle': 'الفخذ + المؤخرة',
      'equipment': 'دمبلز أو بدون أوزان',
      'description': 'قف باستقامة ثم اخطُ للأمام بقدم واحدة وانزل حتى تشكل ركبتاك زاوية 90 درجة. ادفع للخلف وكرر مع القدم الأخرى.',
      'tips': 'حافظ على جذعك مستقيماً طوال الحركة.',
      'sets': '3 مجموعات × 10 تكرار لكل رجل',
    },
    {
      'name': 'تمديد الأرجل',
      'category': 'الأرجل',
      'muscle': 'الفخذ الأمامي',
      'equipment': 'جهاز تمديد الأرجل',
      'description': 'اجلس على الجهاز وضع كاحليك خلف الوسادة. مد ركبتيك لرفع الوزن ثم أنزله ببطء.',
      'tips': 'تمرين عزل ممتاز للفخذ الأمامي.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    {
      'name': 'ثني الأرجل',
      'category': 'الأرجل',
      'muscle': 'الفخذ الخلفي',
      'equipment': 'جهاز ثني الأرجل',
      'description': 'استلقِ على الجهاز مع الكاحلين تحت الوسادة. اثنِ ركبتيك لرفع الوزن نحو مؤخرتك ثم أنزله ببطء.',
      'tips': 'لا ترفع وركيك عن البنش.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    // Abs exercises
    {
      'name': 'كرانش',
      'category': 'البطن',
      'muscle': 'عضلات البطن العلوية',
      'equipment': 'بدون معدات',
      'description': 'استلقِ على ظهرك مع ثني الركبتين. ضع يديك خلف رأسك أو على صدرك. ارفع كتفيك عن الأرض بانقباض عضلات البطن.',
      'tips': 'لا تسحب رقبتك بيديك. ركز على انقباض البطن.',
      'sets': '3 مجموعات × 15-20 تكرار',
    },
    {
      'name': 'رفع الأرجل',
      'category': 'البطن',
      'muscle': 'عضلات البطن السفلية',
      'equipment': 'بدون معدات',
      'description': 'استلقِ على ظهرك مع وضع يديك تحت مؤخرتك. ارفع رجليك المستقيمتين للأعلى ثم أنزلهما ببطء دون لمس الأرض.',
      'tips': 'حافظ على أسفل ظهرك ملتصقاً بالأرض.',
      'sets': '3 مجموعات × 12-15 تكرار',
    },
    {
      'name': 'بلانك',
      'category': 'البطن',
      'muscle': 'عضلات الجذع الكاملة',
      'equipment': 'بدون معدات',
      'description': 'اتخذ وضع الضغط مع الارتكاز على ساعديك. حافظ على جسمك في خط مستقيم من الرأس للكعبين. ابقَ في هذا الوضع.',
      'tips': 'لا ترفع مؤخرتك أو تنزلها. تنفس بشكل طبيعي.',
      'sets': '3 مجموعات × 30-60 ثانية',
    },
    {
      'name': 'دراجة هوائية',
      'category': 'البطن',
      'muscle': 'عضلات البطن الجانبية',
      'equipment': 'بدون معدات',
      'description': 'استلقِ على ظهرك وارفع كتفيك ورجليك. حرك رجليك كأنك تقود دراجة مع لف جذعك لتلمس مرفقك ركبتك المعاكسة.',
      'tips': 'حركة بطيئة ومتحكم بها أفضل من السرعة.',
      'sets': '3 مجموعات × 20 تكرار لكل جانب',
    },
    // Cardio exercises
    {
      'name': 'المشي السريع',
      'category': 'كارديو',
      'muscle': 'القلب + الأرجل',
      'equipment': 'جهاز المشي أو في الخارج',
      'description': 'امشِ بسرعة متوسطة إلى سريعة مع تحريك ذراعيك. حافظ على وضعية مستقيمة ونفس منتظم.',
      'tips': 'ابدأ بـ 20 دقيقة وزِد تدريجياً.',
      'sets': '30-45 دقيقة',
    },
    {
      'name': 'الجري',
      'category': 'كارديو',
      'muscle': 'القلب + الجسم الكامل',
      'equipment': 'جهاز المشي أو في الخارج',
      'description': 'اركض بوتيرة مريحة تسمح لك بالتحدث مع صعوبة. ابدأ ببطء وزِد السرعة تدريجياً.',
      'tips': 'ارتدِ حذاء مناسب. اشرب الماء قبل وبعد.',
      'sets': '20-30 دقيقة',
    },
    {
      'name': 'قفز الحبل',
      'category': 'كارديو',
      'muscle': 'القلب + الأرجل + التنسيق',
      'equipment': 'حبل قفز',
      'description': 'أمسك مقابض الحبل وحركه من معصميك. اقفز بارتفاع قليل يكفي لمرور الحبل تحت قدميك.',
      'tips': 'تمرين ممتاز لحرق السعرات. ابدأ بفترات قصيرة.',
      'sets': '10-15 دقيقة متقطعة',
    },
    {
      'name': 'HIIT',
      'category': 'كارديو',
      'muscle': 'الجسم الكامل',
      'equipment': 'بدون معدات',
      'description': 'تمرين متقطع عالي الكثافة: 30 ثانية تمرين مكثف (مثل الجري في المكان أو البيربي) ثم 30 ثانية راحة. كرر 10-15 مرة.',
      'tips': 'فعال جداً لحرق الدهون. لا تمارسه يومياً.',
      'sets': '15-20 دقيقة',
    },
  ];

  List<Map<String, String>> get _filteredExercises {
    if (_selectedCategory == 'الكل') {
      return _exercises;
    }
    return _exercises.where((e) => e['category'] == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkTeal,
        elevation: 0,
        title: const Text(
          'مكتبة التمارين',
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
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryTeal,
                      AppColors.darkTeal,
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryTeal.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.fitness_center,
                  size: 80,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'قريباً',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkTeal,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'مكتبة التمارين قيد التطوير\nسنوفر لك قريباً مجموعة شاملة من التمارين',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.deepGreen.withOpacity(0.8),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryTeal.withOpacity(0.1),
                      AppColors.lightMint.withOpacity(0.3),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primaryTeal.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.rocket_launch,
                      color: AppColors.primaryTeal,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'نعمل على إضافة محتوى مميز',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkTeal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseCard(Map<String, String> exercise) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shadowColor: AppColors.deepGreen.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryTeal, AppColors.darkTeal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.fitness_center,
            color: AppColors.white,
            size: 24,
          ),
        ),
        title: Text(
          exercise['name']!,
          textAlign: TextAlign.right,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColors.darkTeal,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.lightMint.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  exercise['muscle']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.darkTeal,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.softTeal.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  exercise['category']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.deepGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
        children: [
          const Divider(color: AppColors.softTeal),
          const SizedBox(height: 8),
          // Equipment
          _buildDetailRow('المعدات', exercise['equipment']!, Icons.sports_gymnastics),
          const SizedBox(height: 12),
          // Sets
          _buildDetailRow('التكرارات', exercise['sets']!, Icons.repeat),
          const SizedBox(height: 12),
          // Description
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.softTeal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'طريقة الأداء',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkTeal,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.info_outline, size: 18, color: AppColors.primaryTeal),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  exercise['description']!,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.deepGreen,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Tips
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.goldAccent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.goldAccent.withOpacity(0.3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    exercise['tips']!,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: AppColors.deepGreen,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.lightbulb_outline, size: 20, color: AppColors.goldAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.deepGreen,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: const TextStyle(
            color: AppColors.darkTeal,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        Icon(icon, size: 18, color: AppColors.primaryTeal),
      ],
    );
  }
}
