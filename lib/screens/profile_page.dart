import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Import your target pages
import '../last page/premium_member_page.dart';
import '../last page/refer_to_friends_page.dart';
import '../last page/about_page.dart';
import '../last page/sign_out.dart';
import '../last page/delete_account.dart';
import '../last page/contact_support.dart';

// Shared flag to signal automatic PremiumMemberPage opening
import '../utils/navigation_flags.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  late final User? user;
  late final ImageProvider profileImage;

  bool _premiumOpenedAutomatically = false;

  @override
  void initState() {
    super.initState();

    user = FirebaseAuth.instance.currentUser;

    profileImage = (user?.photoURL != null && user!.photoURL!.isNotEmpty)
        ? NetworkImage(user!.photoURL!)
        : const AssetImage('assets/images/user_avatar.png');

    // Automatically open PremiumMemberPage only if coming from Unlock Premium
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (openPremiumFromUnlockButton && !_premiumOpenedAutomatically) {
        _premiumOpenedAutomatically = true;

        // Reset the flag so manual openings don't trigger this
        openPremiumFromUnlockButton = false;

        showModalBottomSheet(
          context: context,
          backgroundColor: const Color(0xFF0D1616),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          builder: (_) => SizedBox(
            height: MediaQuery.of(context).size.height * 0.85,
            child: const PremiumMemberPage(),
          ),
        );
      }
    });
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0D1616),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTopProfileCard(),
            const SizedBox(height: 12),

            _buildMenuLine(
              context,
              icon: Icons.emoji_events_outlined,
              title: 'Premium Member',
              page: const PremiumMemberPage(),
              useBottomSheet: true,
            ),
            _buildDivider(),

            _buildMenuLine(
              context,
              icon: Icons.thumb_up_outlined,
              title: 'Refer to Friends',
              page: const ReferToFriendsPage(),
              useBottomSheet: true,
            ),
            _buildDivider(),

            _buildMenuLine(
              context,
              icon: Icons.info_outline,
              title: 'About',
              page: const AboutPage(),
              useBottomSheet: false,
            ),
            _buildDivider(),

            _buildMenuLine(
              context,
              icon: Icons.support_agent_outlined,
              title: 'Contact Support',
              page: const ContactSupportPage(),
              useBottomSheet: false,
            ),
            _buildDivider(),

            _buildMenuLine(
              context,
              title: 'Account Management',
            ),

            _buildMenuLine(
              context,
              icon: Icons.arrow_back,
              title: 'Sign Out',
              isDestructive: true,
              verticalPadding: 6,
              page: const SignOutPage(),
              useBottomSheet: true,
            ),
            _buildDivider(),

            _buildMenuLine(
              context,
              icon: Icons.person_off_outlined,
              title: 'Delete Account',
              isDestructive: true,
              verticalPadding: 6,
              page: const DeleteAccountPage(),
              useBottomSheet: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProfileCard() {
    const double circleRadius = 57.5;
    const double circleTopOffset = -28 + circleRadius;
    const double avatarRadius = 55;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CustomPaint(
          painter: _CardWithCirclePainter(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
                top: 100, bottom: 20, left: 18, right: 18),
            child: Column(
              children: [
                Text(
                  user?.displayName ?? "No Name",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  user?.email ?? "No Email",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: circleTopOffset - avatarRadius,
          left: 0,
          right: 0,
          child: Center(
            child: ClipOval(
              child: SizedBox(
                width: avatarRadius * 2,
                height: avatarRadius * 2,
                child: Image(
                  image: profileImage,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuLine(
    BuildContext context, {
    IconData? icon,
    required String title,
    bool isDestructive = false,
    double verticalPadding = 12,
    Widget? page,
    bool useBottomSheet = false,
  }) {
    return InkWell(
      onTap: page != null
          ? () {
              if (useBottomSheet) {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: const Color(0xFF0D1616),
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  builder: (_) => SizedBox(
                    height: MediaQuery.of(context).size.height * 0.85,
                    child: page,
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (_, __, ___) => page,
                    transitionsBuilder: (_, animation, __, child) {
                      final offsetAnimation = Tween<Offset>(
                        begin: const Offset(1, 0),
                        end: Offset.zero,
                      ).animate(animation);

                      return SlideTransition(
                        position: offsetAnimation,
                        child: child,
                      );
                    },
                  ),
                );
              }
            }
          : null,
      child: Padding(
        padding:
            EdgeInsets.symmetric(vertical: verticalPadding, horizontal: 2),
        child: Row(
          children: [
            if (icon != null)
              Icon(
                icon,
                color: isDestructive ? Colors.red : Colors.greenAccent,
              ),
            if (icon != null) const SizedBox(width: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isDestructive ? Colors.red : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      color: Colors.white24,
      thickness: 0.5,
    );
  }
}

class _CardWithCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double borderRadius = 24;
    const double circleRadius = 57.5;
    const double circleTopOffset = -28 + circleRadius;

    const Color greenShade = Color(0xFF69F0AE);

    final Paint rectPaint = Paint()..color = greenShade.withOpacity(0.9);

    final RRect rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(borderRadius),
    );

    canvas.drawRRect(rect, rectPaint);

    final Paint circlePaint = Paint()..color = greenShade.withOpacity(0.9);

    canvas.drawCircle(
      Offset(size.width / 2, circleTopOffset),
      circleRadius,
      circlePaint,
    );

    final Paint liningPaint = Paint()
      ..color = const Color(0xFF0D1616)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    canvas.drawCircle(
      Offset(size.width / 2, circleTopOffset),
      circleRadius,
      liningPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}