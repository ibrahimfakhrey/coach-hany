import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../localization/app_localizations.dart';
import '../utils/constants.dart';
import '../widgets/welcome_hero_card.dart';
import '../widgets/goal_progress_card.dart';
import '../widgets/tip_of_day_card.dart';
import '../widgets/daily_achievement_card.dart';
import '../widgets/service_icon_card.dart';
import '../widgets/gradient_avatar.dart';
import '../widgets/whatsapp_button.dart';
import '../widgets/progress_mini_card.dart';
import '../widgets/language_toggle.dart';
import '../services/weight_storage_service.dart';
import 'daily_tips_screen.dart';
import 'exercise_library_screen.dart';
import 'bmi_calculator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Fetch notifications when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).fetchNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.darkTeal,
        elevation: 0,
        title: Text(
          loc.appName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: _currentIndex == 0 ? _buildHomeContent() : _buildProfileContent(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.deepGreen.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          selectedItemColor: AppColors.primaryTeal,
          unselectedItemColor: AppColors.deepGreen,
          backgroundColor: AppColors.white,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              label: loc.home,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: const Icon(Icons.person),
              label: loc.profile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    final loc = AppLocalizations.of(context);
    
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        return RefreshIndicator(
          onRefresh: () => auth.fetchNotifications(),
          color: AppColors.primaryTeal,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Premium Welcome Hero Card
                WelcomeHeroCard(userName: auth.user?.name ?? ''),
                const SizedBox(height: 20),
                
                // Goal Progress Block
                const GoalProgressCard(),
                const SizedBox(height: 20),
                
                // Tip of the Day
                TipOfDayCard(tip: auth.latestNotification),
                const SizedBox(height: 20),
                
                // Daily Achievement Card
                const DailyAchievementCard(),
                const SizedBox(height: 20),
                
                // Services Section
                Text(
                  loc.services,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkTeal,
                  ),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                  children: [
                    ServiceIconCard(
                      icon: Icons.fitness_center,
                      title: loc.exerciseLibrary,
                      subtitle: loc.browseExercises,
                      color: AppColors.primaryTeal,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ExerciseLibraryScreen()),
                      ),
                    ),
                    ServiceIconCard(
                      icon: Icons.lightbulb,
                      title: loc.dailyTips,
                      subtitle: loc.nutritionTips,
                      color: AppColors.goldAccent,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const DailyTipsScreen()),
                      ),
                    ),
                    ServiceIconCard(
                      icon: Icons.notifications_active,
                      title: loc.notifications,
                      subtitle: loc.coachUpdates,
                      color: AppColors.darkTeal,
                      onTap: () => auth.fetchNotifications(),
                    ),
                    ServiceIconCard(
                      icon: Icons.calculate,
                      title: loc.bmiCalculator,
                      subtitle: loc.calculateBmi,
                      color: AppColors.deepGreen,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BMICalculatorScreen()),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileContent() {
    final loc = AppLocalizations.of(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return Consumer<AuthProvider>(
      builder: (context, auth, child) {
        final lastNotification = auth.latestNotification;
        final lastMessageTime = lastNotification != null
            ? _formatShortDate(lastNotification.createdAt, loc)
            : loc.noMessages;
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Gradient Avatar with Initials
              GradientAvatar(name: auth.user?.name ?? ''),
              const SizedBox(height: 16),
              // User name
              Text(
                auth.user?.name ?? '',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkTeal,
                ),
              ),
              const SizedBox(height: 24),
              
              // WhatsApp Contact Button
              const WhatsAppButton(),
              const SizedBox(height: 24),
              
              // Progress Mini Cards Grid
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: FutureBuilder<double?>(
                      future: _getCurrentWeight(),
                      builder: (context, snapshot) {
                        final weight = snapshot.data;
                        return ProgressMiniCard(
                          icon: Icons.monitor_weight,
                          label: loc.lastWeight,
                          value: weight != null ? '${weight.toStringAsFixed(1)} ${loc.kg}' : '--',
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ProgressMiniCard(
                      icon: Icons.message,
                      label: loc.lastMessage,
                      value: lastMessageTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // User Info Cards
              _buildInfoCard(
                icon: Icons.person,
                title: loc.name,
                value: auth.user?.name ?? '',
                isArabic: languageProvider.isArabic,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                icon: Icons.phone,
                title: loc.phone,
                value: auth.user?.phone ?? '',
                isArabic: languageProvider.isArabic,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                icon: Icons.card_membership,
                title: loc.subscriptionStatus,
                value: auth.user?.isPaid == true
                    ? loc.subscribed
                    : loc.notSubscribed,
                valueColor: auth.user?.isPaid == true
                    ? AppColors.primaryTeal
                    : AppColors.error,
                isArabic: languageProvider.isArabic,
              ),
              const SizedBox(height: 24),
              
              // Language Toggle Card
              const LanguageToggleCard(),
              const SizedBox(height: 24),
              
              // Logout button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout, color: AppColors.white),
                  label: Text(
                    loc.logout,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Future<double?> _getCurrentWeight() async {
    final weightService = WeightStorageService();
    return await weightService.getCurrentWeight();
  }
  
  String _formatShortDate(DateTime date, AppLocalizations loc) {
    final now = DateTime.now();
    final diff = now.difference(date);
    
    if (diff.inDays > 0) {
      return loc.daysAgo(diff.inDays);
    } else if (diff.inHours > 0) {
      return loc.hoursAgo(diff.inHours);
    } else {
      return loc.justNow;
    }
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    Color? valueColor,
    required bool isArabic,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.softTeal.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.deepGreen.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: valueColor ?? AppColors.darkTeal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryTeal.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: AppColors.primaryTeal,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          loc.logout,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.darkTeal,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          loc.logoutConfirm,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.deepGreen),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              loc.no,
              style: const TextStyle(color: AppColors.deepGreen),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await Provider.of<AuthProvider>(context, listen: false).logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text(
              loc.yes,
              style: const TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }
}
