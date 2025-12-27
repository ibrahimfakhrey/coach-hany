import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/constants.dart';

class DailyTipsScreen extends StatelessWidget {
  const DailyTipsScreen({super.key});

  static const List<Map<String, String>> _tips = [
    {
      'title': 'اشرب الماء بانتظام',
      'content': 'اشرب على الأقل 8 أكواب من الماء يومياً. الماء يساعد على تحسين الهضم، تنظيم درجة حرارة الجسم، وتعزيز صحة البشرة. حاول شرب كوب من الماء قبل كل وجبة بـ 30 دقيقة.',
      'icon': '💧',
      'category': 'تغذية',
      'source': 'Mayo Clinic',
      'sourceUrl': 'https://www.mayoclinic.org/healthy-lifestyle/nutrition-and-healthy-eating/in-depth/water/art-20044256',
    },
    {
      'title': 'النوم الكافي',
      'content': 'احرص على النوم من 7-8 ساعات يومياً. النوم الجيد يساعد على بناء العضلات، تجديد الطاقة، وتحسين الأداء الرياضي. تجنب استخدام الهاتف قبل النوم بساعة.',
      'icon': '😴',
      'category': 'صحة عامة',
      'source': 'CDC',
      'sourceUrl': 'https://www.cdc.gov/sleep/about_sleep/how_much_sleep.html',
    },
    {
      'title': 'البروتين في كل وجبة',
      'content': 'تناول مصدر بروتين في كل وجبة رئيسية. البروتين ضروري لبناء العضلات والشعور بالشبع. المصادر الجيدة: الدجاج، السمك، البيض، البقوليات، ومنتجات الألبان.',
      'icon': '🍗',
      'category': 'تغذية',
      'source': 'Harvard Health',
      'sourceUrl': 'https://www.health.harvard.edu/blog/how-much-protein-do-you-need-every-day-201506188096',
    },
    {
      'title': 'الإحماء قبل التمرين',
      'content': 'لا تبدأ التمرين بدون إحماء! 5-10 دقائق من الإحماء تحمي عضلاتك من الإصابات، تحسن أداءك، وتزيد تدفق الدم للعضلات. ابدأ بالمشي السريع أو تمارين الإطالة.',
      'icon': '🏃',
      'category': 'تمارين',
      'source': 'American Heart Association',
      'sourceUrl': 'https://www.heart.org/en/healthy-living/fitness/fitness-basics/warm-up-cool-down',
    },
    {
      'title': 'تجنب السكريات المصنعة',
      'content': 'قلل من السكريات المضافة والمشروبات الغازية. استبدلها بالفواكه الطبيعية للحصول على الطاقة. السكريات المصنعة تسبب ارتفاع سريع ثم انخفاض في الطاقة.',
      'icon': '🍎',
      'category': 'تغذية',
      'source': 'WHO',
      'sourceUrl': 'https://www.who.int/news-room/fact-sheets/detail/healthy-diet',
    },
    {
      'title': 'التمارين المركبة',
      'content': 'ركز على التمارين المركبة مثل السكوات والديدلفت والبنش برس. هذه التمارين تعمل على عدة مجموعات عضلية في نفس الوقت وتحرق سعرات أكثر.',
      'icon': '💪',
      'category': 'تمارين',
      'source': 'ACSM',
      'sourceUrl': 'https://www.acsm.org/education-resources/trending-topics-resources/resource-library/detail?id=962b0f4b-e36f-4e31-9e42-95ddd7c5a6a8',
    },
    {
      'title': 'وجبة ما بعد التمرين',
      'content': 'تناول وجبة غنية بالبروتين والكربوهيدرات خلال 30-60 دقيقة بعد التمرين. هذا يساعد على استشفاء العضلات وتعويض الطاقة المفقودة.',
      'icon': '🥤',
      'category': 'تغذية',
      'source': 'ISSN',
      'sourceUrl': 'https://jissn.biomedcentral.com/articles/10.1186/s12970-017-0177-8',
    },
    {
      'title': 'الراحة بين التمارين',
      'content': 'امنح عضلاتك يوم راحة على الأقل بين تمارين نفس المجموعة العضلية. العضلات تنمو أثناء الراحة وليس أثناء التمرين.',
      'icon': '🛋️',
      'category': 'تمارين',
      'source': 'NSCA',
      'sourceUrl': 'https://www.nsca.com/education/articles/kinetic-select/rest-interval-between-sets-in-strength-training/',
    },
    {
      'title': 'الألياف الغذائية',
      'content': 'تناول الخضروات والفواكه والحبوب الكاملة يومياً. الألياف تحسن الهضم، تساعد على الشبع، وتنظم مستوى السكر في الدم.',
      'icon': '🥗',
      'category': 'تغذية',
      'source': 'Mayo Clinic',
      'sourceUrl': 'https://www.mayoclinic.org/healthy-lifestyle/nutrition-and-healthy-eating/in-depth/fiber/art-20043983',
    },
    {
      'title': 'تتبع تقدمك',
      'content': 'سجل تمارينك وأوزانك ووجباتك. التتبع يساعدك على رؤية تقدمك، تحديد نقاط الضعف، والبقاء متحمساً لتحقيق أهدافك.',
      'icon': '📊',
      'category': 'نصائح عامة',
      'source': 'NIH',
      'sourceUrl': 'https://www.niddk.nih.gov/health-information/weight-management/keep-track-your-progress',
    },
    {
      'title': 'الدهون الصحية',
      'content': 'لا تخف من الدهون الصحية! زيت الزيتون، الأفوكادو، المكسرات، والأسماك الدهنية ضرورية لصحة القلب والدماغ وامتصاص الفيتامينات.',
      'icon': '🥑',
      'category': 'تغذية',
      'source': 'American Heart Association',
      'sourceUrl': 'https://www.heart.org/en/healthy-living/healthy-eating/eat-smart/fats/healthy-cooking-oils',
    },
    {
      'title': 'التنفس أثناء التمرين',
      'content': 'تنفس بشكل صحيح: ازفر عند الرفع واستنشق عند الإنزال. التنفس الصحيح يزيد من قوتك ويمنع الدوخة أثناء التمرين.',
      'icon': '🌬️',
      'category': 'تمارين',
      'source': 'ACE Fitness',
      'sourceUrl': 'https://www.acefitness.org/resources/everyone/blog/5158/breathing-during-exercise/',
    },
  ];

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkTeal,
        elevation: 0,
        title: const Text(
          'نصائح يومية',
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
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Medical Disclaimer
          Container(
            margin: const EdgeInsets.only(bottom: 16),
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
                      'تنويه هام',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkTeal,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.info_outline, color: AppColors.goldAccent, size: 22),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'المعلومات المقدمة هنا للأغراض التعليمية فقط ولا تُعد بديلاً عن الاستشارة الطبية المتخصصة. يُرجى استشارة طبيب أو أخصائي تغذية قبل البدء في أي برنامج غذائي أو رياضي.',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.deepGreen,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          // Tips list
          ..._tips.asMap().entries.map((entry) {
            return _buildTipCard(entry.value, entry.key);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildTipCard(Map<String, String> tip, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: index % 2 == 0
              ? [AppColors.softTeal.withOpacity(0.5), AppColors.lightMint.withOpacity(0.3)]
              : [AppColors.lightMint.withOpacity(0.3), AppColors.softTeal.withOpacity(0.5)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepGreen.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryTeal.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tip['category']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.darkTeal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                // Icon and title
                Row(
                  children: [
                    Text(
                      tip['title']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkTeal,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      tip['icon']!,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Content
            Text(
              tip['content']!,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.deepGreen,
                height: 1.7,
              ),
            ),
            // Source citation
            if (tip['source'] != null && tip['sourceUrl'] != null) ...[
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => _launchUrl(tip['sourceUrl']!),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.open_in_new,
                        size: 14,
                        color: AppColors.primaryTeal,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'المصدر: ${tip['source']}',
                        style: const TextStyle(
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
            ],
          ],
        ),
      ),
    );
  }
}
