import 'package:flutter/material.dart';

void main() {
  runApp(const ViralMotionAI());
}

class ViralMotionAI extends StatelessWidget {
  const ViralMotionAI({super.key});

  static const Color _background = Color(0xFF0B0B12);
  static const Color _surface = Color(0xFF151520);
  static const Color _purple = Color(0xFF9B7BFF);
  static const Color _cyan = Color(0xFF64D8FF);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _purple,
      brightness: Brightness.dark,
      surface: _surface,
    );

    return MaterialApp(
      title: 'ViralMotion AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _background,
        appBarTheme: const AppBarTheme(
          backgroundColor: _background,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color _muted = Color(0xFF9A99AA);
  static const Color _purple = ViralMotionAI._purple;
  static const Color _cyan = ViralMotionAI._cyan;

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$feature creation is coming soon.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF292638),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [_purple, Color(0xFF6550D8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: const Icon(Icons.movie_creation_outlined, size: 20),
            ),
            const SizedBox(width: 11),
            const Text(
              'ViralMotion',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
            const SizedBox(width: 5),
            const Text(
              'AI',
              style: TextStyle(
                color: _purple,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _showComingSoon(context, 'Notifications'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 20),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: const Color(0xFF292638),
              child: Text(
                'V',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1050),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 36),
              children: [
                _WelcomeBanner(onCreateTap: () => _showComingSoon(context, 'Video')),
                const SizedBox(height: 34),
                const Text(
                  'What would you like to create?',
                  style: TextStyle(
                    fontSize: 21,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Choose a starting point. Your next viral video is just a few steps away.',
                  style: TextStyle(color: _muted, fontSize: 14, height: 1.5),
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 620;
                    final textCard = _CreationCard(
                      icon: Icons.auto_awesome_rounded,
                      title: 'Text to Video',
                      description:
                          'Turn a simple idea or prompt into a polished video with AI.',
                      tag: 'IDEA TO VIDEO',
                      accent: _purple,
                      buttonLabel: 'Write a prompt',
                      onTap: () => _showComingSoon(context, 'Text-to-video'),
                    );
                    final imageCard = _CreationCard(
                      icon: Icons.image_outlined,
                      title: 'Image to Video',
                      description:
                          'Bring a still image to life with motion, atmosphere, and style.',
                      tag: 'IMAGE TO VIDEO',
                      accent: _cyan,
                      buttonLabel: 'Choose an image',
                      onTap: () => _showComingSoon(context, 'Image-to-video'),
                    );

                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment stretch,
                        children: [
                          Expanded(child: textCard),
                          const SizedBox(width: 16),
                          Expanded(child: imageCard),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        textCard,
                        const SizedBox(height: 14),
                        imageCard,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF12121B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.bolt_rounded, color: Color(0xFFFFCF70), size: 21),
                      SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          'Made for creators',
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                      ),
                      Text(
                        'Create • Customize • Share',
                        style: TextStyle(color: _muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                const Row(
                  children: [
                    Icon(Icons.history_rounded, size: 19, color: _muted),
                    SizedBox(width: 9),
                    Text(
                      'Your recent videos',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                    ),
                    Spacer(),
                    Text(
                      'Nothing here yet',
                      style: TextStyle(color: _muted, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF12121B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.video_library_outlined, color: _muted, size: 22),
                      SizedBox(width: 13),
                      Expanded(
                        child: Text(
                          'Videos you create will appear here.',
                          style: TextStyle(color: _muted, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.onCreateTap});

  final VoidCallback onCreateTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF25203D), Color(0xFF171827), Color(0xFF14232D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            top: -25,
            child: Icon(
              Icons.auto_awesome,
              size: 140,
              color: Colors.white.withValues(alpha: 0.035),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: Color(0xFFC1AFFF), size: 14),
                    SizedBox(width: 6),
                    Text(
                      'YOUR AI CREATIVE STUDIO',
                      style: TextStyle(
                        color: Color(0xFFD8D1F3),
                        fontSize: 10,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Make your ideas\nmove.',
                style: TextStyle(
                  fontSize: 34,
                  height: 1.08,
                  letterSpacing: -1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Create scroll-stopping videos with the power of AI.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.68),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onCreateTap,
                icon: const Icon(Icons.add_rounded, size: 19),
                label: const Text('Start creating'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF9B7BFF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CreationCard extends StatelessWidget {
  const _CreationCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
    required this.accent,
    required this.buttonLabel,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final String tag;
  final Color accent;
  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF151520),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          constraints: const BoxConstraints(minHeight: 230),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: accent, size: 23),
                  ),
                  const Spacer(),
                  Text(
                    tag,
                    style: TextStyle(
                      color: accent,
                      fontSize: 9,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(color: Color(0xFF9A99AA), fontSize: 13, height: 1.5),
              ),
              const Spacer(),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    buttonLabel,
                    style: TextStyle(color: accent, fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.arrow_forward_rounded, color: accent, size: 17),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
