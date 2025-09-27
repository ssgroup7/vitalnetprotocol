import 'package:flutter/material.dart';
import '../theme.dart';
import '../router.dart';

class VitalFooter extends StatelessWidget {
  const VitalFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Container(
      decoration: BoxDecoration(
        color: kSurface.withValues(alpha: 0.3),
        border: const Border(top: BorderSide(color: Color(0xFF1E2635))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.spaceBetween,
            children: [
              SizedBox(
                width: isWide ? 380 : double.infinity,
                child: _about(),
              ),
              SizedBox(
                width: isWide ? 220 : 260,
                child: _quickLinks(context),
              ),
              SizedBox(
                width: isWide ? 220 : 260,
                child: _legal(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _about() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Image.asset('assets/vi.png', width: 28, height: 28),
        const SizedBox(width: 10),
        const Text('Vital Network',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ]),
      const SizedBox(height: 10),
      const Text(
        'Vital Network is an airdrop discovery platform that helps users find, '
        'verify, and participate in Web3 campaigns safely. We prioritize '
        'clarity and trust—pairing curated listings with simple tools to '
        'review contracts and read project docs in one place.',
        style: TextStyle(color: kTextMuted, height: 1.5),
      ),
      const SizedBox(height: 12),
      DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: ctaGradient(),
        ),
        child: const SizedBox(height: 4, width: 120),
      ),
    ]);
  }

  Widget _linkButton(String label, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        foregroundColor: kTextMain,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(label, style: const TextStyle(color: kTextMuted)),
      ),
    );
  }

  Widget _quickLinks(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Quick Links', style: TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      _linkButton('Home', () => vitalRouterDelegate.setRoute(VitalRoute.home)),
      _linkButton(
          'Contract', () => vitalRouterDelegate.setRoute(VitalRoute.contract)),
      _linkButton('Whitepaper',
          () => vitalRouterDelegate.setRoute(VitalRoute.whitepaper)),
    ]);
  }

  Widget _legal(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Legal', style: TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      _linkButton('Terms & Conditions', () => _showTerms(context)),
      _linkButton('Privacy Policy', () => _showPrivacy(context)),
    ]);
  }

  Future<void> _showTerms(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Vital – Terms of Service'),
        content: const SingleChildScrollView(
          child: Text(
            'By using Vital Network, you agree that you are legally permitted to '
            'participate in airdrops in your jurisdiction. VI tokens are utility '
            'rewards within the Vital ecosystem and do not represent equity or '
            'an investment contract. One account per person. Abuse, fraud, or '
            'automated sign‑ups may lead to disqualification. You are responsible '
            'for safeguarding private keys and complying with applicable laws. '
            'Vital may update reward criteria and timelines at any time.',
            style: TextStyle(color: kTextMuted, height: 1.5),
          ),
        ),
        actions: const [
          _DialogDoneButton(),
        ],
      ),
    );
  }

  Future<void> _showPrivacy(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: kSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Vital – Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'We collect minimal data required to operate the app and improve '
            'the product (e.g., usage metrics and device identifiers). If you '
            'opt‑in, we may store referral codes and wallet addresses to enable '
            'rewards. We encrypt data in transit and at rest where supported, '
            'but no system is 100% secure. You can request deletion of your '
            'account data subject to operational constraints.',
            style: TextStyle(color: kTextMuted, height: 1.5),
          ),
        ),
        actions: const [
          _DialogDoneButton(),
        ],
      ),
    );
  }
}

class _DialogDoneButton extends StatelessWidget {
  const _DialogDoneButton();

  @override
  Widget build(BuildContext context) {
    return GradientButton(
      onPressed: () => Navigator.of(context).pop(),
      child: const Text('Done',
          style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black)),
    );
  }
}
