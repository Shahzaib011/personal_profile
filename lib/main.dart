import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ProfileCardApp());
}

// ─────────────────────────────────────────────
// App Root
// ─────────────────────────────────────────────
class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A1A2E),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.dmSansTextTheme(),
      ),
      home: const ProfileCardScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// Profile Data Model
// ─────────────────────────────────────────────
class ProfileData {
  final String name;
  final String profession;
  final String tagline;
  final String phone;
  final String email;
  final String avatarUrl;
  final List<SkillTag> skills;

  const ProfileData({
    required this.name,
    required this.profession,
    required this.tagline,
    required this.phone,
    required this.email,
    required this.avatarUrl,
    required this.skills,
  });
}

class SkillTag {
  final String label;
  final Color color;
  const SkillTag(this.label, this.color);
}

// ─────────────────────────────────────────────
// Profile Card Screen
// ─────────────────────────────────────────────
class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final ProfileData _profile = const ProfileData(
    name: 'Muhammad Shahzaib',
    profession: 'Flutter & PHP Developer',
    tagline: 'Crafting elegant apps & scalable backends',
    phone: '+92 3410440144',
    email: 'shahzaibzaibi415@gmail.com',
    avatarUrl:
        'https://api.dicebear.com/8.x/avataaars/png?seed=shahzaib&backgroundColor=b6e3f4',
    skills: [
      SkillTag('Flutter', Color(0xFF54C5F8)),
      SkillTag('Dart', Color(0xFF0175C2)),
      SkillTag('PHP', Color(0xFF8892BF)),
      SkillTag('Laravel', Color(0xFFFF2D20)),
      SkillTag('MySQL', Color(0xFF00758F)),
      SkillTag('REST APIs', Color(0xFF34A853)),
    ],
  );

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutCubic,
    ));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  // ── Helpers ──────────────────────────────────
  Future<void> _launchPhone() async {
    final uri = Uri(scheme: 'tel', path: _profile.phone);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _launchEmail() async {
    final uri = Uri(scheme: 'mailto', path: _profile.email);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  // ── Build ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        title: Text(
          'My Portfolio',
          style: GoogleFonts.dmSans(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, color: Colors.white70),
            onPressed: () {},
            tooltip: 'Share Profile',
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 36),
          child: FadeTransition(
            opacity: _fadeAnim,
            child: SlideTransition(
              position: _slideAnim,
              child: _buildProfileCard(context),
            ),
          ),
        ),
      ),
    );
  }

  // ── Profile Card ──────────────────────────────
  Widget _buildProfileCard(BuildContext context) {
    return Card(
      elevation: 20,
      shadowColor: const Color(0xFF1A1A2E).withOpacity(0.18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
      ),
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header Banner ──
          _buildHeaderBanner(),

          // ── Body ──
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
            child: Column(
              children: [
                // Avatar overlapping the banner
                const SizedBox(height: 8),
                _buildAvatar(),
                const SizedBox(height: 16),

                // Name
                Text(
                  _profile.name,
                  style: GoogleFonts.dmSans(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1A1A2E),
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),

                // Profession badge
                _buildProfessionBadge(),
                const SizedBox(height: 8),

                // Tagline
                Text(
                  _profile.tagline,
                  style: GoogleFonts.dmSans(
                    fontSize: 13.5,
                    color: Colors.grey.shade500,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Divider
                Divider(color: Colors.grey.shade100, thickness: 1.5),
                const SizedBox(height: 20),

                // Contact info
                _buildContactRow(
                  icon: Icons.phone_rounded,
                  label: 'Phone',
                  value: _profile.phone,
                  iconColor: const Color(0xFF34A853),
                  onTap: _launchPhone,
                ),
                const SizedBox(height: 14),
                _buildContactRow(
                  icon: Icons.email_rounded,
                  label: 'Email',
                  value: _profile.email,
                  iconColor: const Color(0xFFEA4335),
                  onTap: _launchEmail,
                ),

                const SizedBox(height: 26),
                Divider(color: Colors.grey.shade100, thickness: 1.5),
                const SizedBox(height: 20),

                // Skills
                _buildSkillsSection(),
                const SizedBox(height: 24),

                // CTA Buttons
                _buildActionButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Header Banner ─────────────────────────────
  Widget _buildHeaderBanner() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: Container(
        height: 110,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // Decorative circles
            Positioned(
              top: -20,
              right: -20,
              child: _decorCircle(80, Colors.white.withOpacity(0.05)),
            ),
            Positioned(
              bottom: -30,
              left: 30,
              child: _decorCircle(100, Colors.white.withOpacity(0.04)),
            ),
            Positioned(
              top: 20,
              right: 60,
              child: _decorCircle(30, Colors.white.withOpacity(0.06)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _decorCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  // ── Avatar ────────────────────────────────────
  Widget _buildAvatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0F3460).withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 54,
            backgroundColor: const Color(0xFFE8F4FD),
            child: CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(_profile.avatarUrl),
              onBackgroundImageError: (_, __) {},
              child: null,
            ),
          ),
        ),
        // Online indicator
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: const Color(0xFF34A853),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
          ),
        ),
      ],
    );
  }

  // ── Profession Badge ──────────────────────────
  Widget _buildProfessionBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF0F3460).withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF0F3460).withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Text(
        _profile.profession,
        style: GoogleFonts.dmSans(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F3460),
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  // ── Contact Row ───────────────────────────────
  Widget _buildContactRow({
    required IconData icon,
    required String label,
    required String value,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 11,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.dmSans(
                  fontSize: 14.5,
                  color: const Color(0xFF1A1A2E),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          Icon(Icons.arrow_forward_ios_rounded,
              size: 14, color: Colors.grey.shade300),
        ],
      ),
    );
  }

  // ── Skills Section ────────────────────────────
  Widget _buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SKILLS',
          style: GoogleFonts.dmSans(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade400,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _profile.skills
              .map((skill) => _buildSkillChip(skill))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSkillChip(SkillTag skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: skill.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: skill.color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        skill.label,
        style: GoogleFonts.dmSans(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: skill.color.withOpacity(0.85),
        ),
      ),
    );
  }

  // ── Action Buttons ────────────────────────────
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _ActionButton(
            label: 'Call Now',
            icon: Icons.phone_rounded,
            onTap: _launchPhone,
            isPrimary: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionButton(
            label: 'Send Email',
            icon: Icons.email_rounded,
            onTap: _launchEmail,
            isPrimary: false,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Action Button Widget
// ─────────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: isPrimary
              ? const LinearGradient(
                  colors: [Color(0xFF1A1A2E), Color(0xFF0F3460)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isPrimary ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: isPrimary
              ? null
              : Border.all(
                  color: const Color(0xFF1A1A2E).withOpacity(0.2),
                  width: 1.5,
                ),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: const Color(0xFF0F3460).withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 17,
              color: isPrimary ? Colors.white : const Color(0xFF1A1A2E),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.dmSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isPrimary ? Colors.white : const Color(0xFF1A1A2E),
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
