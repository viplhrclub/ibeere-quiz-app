import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';
import 'package:flutterquiz/core/theme/gradients.dart';
import 'package:flutterquiz/ui/widgets/decorative_elements.dart';

class HomeScreenNew extends StatefulWidget {
  const HomeScreenNew({super.key});

  @override
  State<HomeScreenNew> createState() => _HomeScreenNewState();
}

class _HomeScreenNewState extends State<HomeScreenNew> {
  int _selectedNavIndex = 0;

  final List<_CategoryData> _categories = [
    _CategoryData(
      title: 'General Knowledge',
      subtitle: '45 Questions',
      icon: Icons.lightbulb_outline,
      gradient: IbeereGradients.purple,
      color: IbeereColors.secondary,
    ),
    _CategoryData(
      title: 'Science',
      subtitle: '38 Questions',
      icon: Icons.science_outlined,
      gradient: IbeereGradients.green,
      color: IbeereColors.success,
    ),
    _CategoryData(
      title: 'Sports',
      subtitle: '42 Questions',
      icon: Icons.sports_soccer_outlined,
      gradient: IbeereGradients.blue,
      color: IbeereColors.accent,
    ),
    _CategoryData(
      title: 'History',
      subtitle: '35 Questions',
      icon: Icons.history_edu_outlined,
      gradient: IbeereGradients.orange,
      color: IbeereColors.warning,
    ),
    _CategoryData(
      title: 'Geography',
      subtitle: '50 Questions',
      icon: Icons.public_outlined,
      gradient: IbeereGradients.cyan,
      color: IbeereColors.info,
    ),
    _CategoryData(
      title: 'Entertainment',
      subtitle: '40 Questions',
      icon: Icons.movie_outlined,
      gradient: IbeereGradients.pink,
      color: IbeereColors.primary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConfettiBackground(
        shapeCount: 15,
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(IbeereSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuickStats(),
                      const SizedBox(height: IbeereSpacing.xl),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Categories',
                            style: TextStyle(
                              fontSize: IbeereTypography.xl,
                              fontWeight: IbeereTypography.bold,
                              color: IbeereColors.gray800,
                              fontFamily: IbeereTypography.fontFamily,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'See All',
                              style: TextStyle(
                                fontSize: IbeereTypography.sm,
                                color: IbeereColors.primary,
                                fontWeight: IbeereTypography.medium,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: IbeereSpacing.md),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.5,
                          crossAxisSpacing: IbeereSpacing.lg,
                          mainAxisSpacing: IbeereSpacing.lg,
                        ),
                        itemCount: _categories.length,
                        itemBuilder: (context, index) {
                          return _buildCategoryCard(_categories[index]);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(IbeereSpacing.lg),
      child: Row(
        children: [
          const GradientAvatar(
            size: 50,
            gradientColors: IbeereColors.pinkGradient,
          ),
          const SizedBox(width: IbeereSpacing.md),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Player!',
                  style: TextStyle(
                    fontSize: IbeereTypography.lg,
                    fontWeight: IbeereTypography.bold,
                    color: IbeereColors.gray800,
                    fontFamily: IbeereTypography.fontFamily,
                  ),
                ),
                Text(
                  'Ready for a quiz?',
                  style: TextStyle(
                    fontSize: IbeereTypography.sm,
                    color: IbeereColors.gray600,
                    fontFamily: IbeereTypography.fontFamily,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: IbeereSpacing.md,
              vertical: IbeereSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: IbeereColors.surface,
              borderRadius: BorderRadius.circular(IbeereBorderRadius.full),
              boxShadow: const [IbeereShadows.sm],
            ),
            child: Row(
              children: [
                Icon(Icons.monetization_on, color: IbeereColors.warning, size: 20),
                const SizedBox(width: IbeereSpacing.xs),
                const Text(
                  '1,250',
                  style: TextStyle(
                    fontSize: IbeereTypography.base,
                    fontWeight: IbeereTypography.bold,
                    color: IbeereColors.gray800,
                    fontFamily: IbeereTypography.fontFamily,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: IbeereSpacing.sm),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            color: IbeereColors.gray700,
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Container(
      padding: const EdgeInsets.all(IbeereSpacing.lg),
      decoration: BoxDecoration(
        gradient: IbeereGradients.pink,
        borderRadius: BorderRadius.circular(IbeereBorderRadius.xl),
        boxShadow: const [IbeereShadows.md],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Rank', '#124', Icons.emoji_events_outlined),
          Container(width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
          _buildStatItem('Points', '2,450', Icons.stars_outlined),
          Container(width: 1, height: 40, color: Colors.white.withOpacity(0.3)),
          _buildStatItem('Streak', '7 days', Icons.local_fire_department_outlined),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: IbeereSpacing.xs),
        Text(
          value,
          style: const TextStyle(
            fontSize: IbeereTypography.lg,
            fontWeight: IbeereTypography.bold,
            color: Colors.white,
            fontFamily: IbeereTypography.fontFamily,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: IbeereTypography.xs,
            color: Colors.white.withOpacity(0.8),
            fontFamily: IbeereTypography.fontFamily,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(_CategoryData category) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          gradient: category.gradient,
          borderRadius: BorderRadius.circular(IbeereBorderRadius.xl),
          boxShadow: const [IbeereShadows.md],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                category.icon,
                size: 80,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(IbeereSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    category.icon,
                    color: Colors.white,
                    size: 32,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.title,
                        style: const TextStyle(
                          fontSize: IbeereTypography.base,
                          fontWeight: IbeereTypography.bold,
                          color: Colors.white,
                          fontFamily: IbeereTypography.fontFamily,
                        ),
                      ),
                      const SizedBox(height: IbeereSpacing.xs),
                      Text(
                        category.subtitle,
                        style: TextStyle(
                          fontSize: IbeereTypography.xs,
                          color: Colors.white.withOpacity(0.8),
                          fontFamily: IbeereTypography.fontFamily,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: IbeereColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
          _buildNavItem(1, Icons.extension_outlined, Icons.extension, 'Quiz Zone'),
          _buildNavItem(2, Icons.games_outlined, Icons.games, 'Play Zone'),
          _buildNavItem(3, Icons.leaderboard_outlined, Icons.leaderboard, 'Leaderboard'),
          _buildNavItem(4, Icons.person_outline, Icons.person, 'Profile'),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData inactiveIcon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _selectedNavIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(IbeereSpacing.sm),
            decoration: isSelected
                ? BoxDecoration(
                    gradient: IbeereGradients.pink,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: IbeereColors.primary.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  )
                : null,
            child: Icon(
              isSelected ? activeIcon : inactiveIcon,
              color: isSelected ? Colors.white : IbeereColors.gray500,
              size: 24,
            ),
          ),
          const SizedBox(height: IbeereSpacing.xs),
          Text(
            label,
            style: TextStyle(
              fontSize: IbeereTypography.xs,
              color: isSelected ? IbeereColors.primary : IbeereColors.gray500,
              fontWeight:
                  isSelected ? IbeereTypography.semibold : IbeereTypography.normal,
              fontFamily: IbeereTypography.fontFamily,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final Color color;

  _CategoryData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.color,
  });
}
