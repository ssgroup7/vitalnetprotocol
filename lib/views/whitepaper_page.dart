import 'package:flutter/material.dart';
import '../widgets/page_container.dart';
import '../theme.dart';
import '../services/ai_service.dart';

class WhitepaperPage extends StatefulWidget {
  const WhitepaperPage({super.key});

  @override
  State<WhitepaperPage> createState() => _WhitepaperPageState();
}

class _WhitepaperPageState extends State<WhitepaperPage>
    with TickerProviderStateMixin {
  final AiService _aiService = AiService();
  late final AnimationController _animationController;
  late final AnimationController _aiController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;

  String _selectedSection = 'Overview';
  bool _isAiAnalyzing = false;
  List<Map<String, dynamic>> _aiInsights = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _aiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _slideUp =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _aiController, curve: Curves.easeOut),
    );
    _animationController.forward();
    _aiController.forward();
    _loadAiInsights();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _aiController.dispose();
    super.dispose();
  }

  Future<void> _loadAiInsights() async {
    setState(() => _isAiAnalyzing = true);
    await _aiService.simulateAiProcessing();

    setState(() {
      _aiInsights = [
        {
          'title': 'AI-Powered Tokenomics Analysis',
          'description':
              'Our AI has analyzed the token distribution and predicts optimal allocation strategies.',
          'confidence': 94,
          'category': 'Tokenomics',
        },
        {
          'title': 'Smart Contract Security Assessment',
          'description':
              'AI evaluation shows high security standards with multi-signature protection.',
          'confidence': 96,
          'category': 'Security',
        },
        {
          'title': 'Market Potential Prediction',
          'description':
              'Machine learning models predict strong adoption potential in Q1-Q2 2025.',
          'confidence': 89,
          'category': 'Analytics',
        },
      ];
      _isAiAnalyzing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;
    return SingleChildScrollView(
      child: PageContainer(
        child: FadeTransition(
          opacity: _fadeIn,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              const SizedBox(height: 24),
              _aiNavigationSection(context, isWide),
              const SizedBox(height: 24),
              _aiInsightsSection(context, isWide),
              const SizedBox(height: 24),
              _protocolSection(context, isWide),
              const SizedBox(height: 18),
              _securityGrowth(context, isWide),
              const SizedBox(height: 18),
              _tokenomics(context, isWide),
              const SizedBox(height: 18),
              _technology(context, isWide),
              const SizedBox(height: 18),
              _roadmap(context, isWide),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
          ),
          const SizedBox(width: 6),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: kAccent.withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Icon(Icons.auto_awesome, size: 28, color: kAccent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI-Enhanced VITAL Whitepaper',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Interactive Intelligence Analysis & Smart Navigation',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: kAccent)),
              ],
            ),
          ),
        ]),
        const SizedBox(height: 12),
        Text('Revolutionary Intelligence Token with AI-Powered Insights',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: kTextMuted)),
      ],
    );
  }

  Widget _aiNavigationSection(BuildContext context, bool isWide) {
    final sections = [
      'Overview',
      'Tokenomics',
      'Technology',
      'Security',
      'Roadmap'
    ];

    return Container(
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E2635)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.navigation, color: kAccent),
              const SizedBox(width: 8),
              Text('AI-Powered Navigation',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const Spacer(),
              if (_isAiAnalyzing)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: kAccent,
                    strokeWidth: 2,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: sections
                .map((section) => GestureDetector(
                      onTap: () => setState(() => _selectedSection = section),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: _selectedSection == section
                              ? kAccent.withValues(alpha: 0.3)
                              : kBackground,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _selectedSection == section
                                ? kAccent
                                : const Color(0xFF253049),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_selectedSection == section)
                              Icon(Icons.auto_awesome,
                                  size: 16, color: kAccent),
                            if (_selectedSection == section)
                              const SizedBox(width: 6),
                            Text(section,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: _selectedSection == section
                                          ? kAccent
                                          : kTextMuted,
                                      fontWeight: _selectedSection == section
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                    )),
                          ],
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _aiInsightsSection(BuildContext context, bool isWide) {
    return SlideTransition(
      position: _slideUp,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [kAccent.withValues(alpha: 0.3), kPrimary.withValues(alpha: 0.3)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kAccent.withValues(alpha: 0.3)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, color: kAccent),
                const SizedBox(width: 8),
                Text('AI Analysis & Insights',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: kAccent.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('LIVE ANALYSIS',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: kAccent, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_isAiAnalyzing)
              Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(color: kAccent),
                    const SizedBox(height: 12),
                    Text('AI is analyzing the whitepaper...',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: kTextMuted)),
                  ],
                ),
              )
            else
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: _aiInsights
                    .map((insight) => SizedBox(
                          width: isWide ? 400 : double.infinity,
                          child: Card(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: LinearGradient(
                                  colors: [
                                    kAccent.withValues(alpha: 0.3),
                                    Colors.transparent
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          gradient: ctaGradient(),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(Icons.auto_awesome,
                                            color: Colors.black, size: 18),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(insight['title'],
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleMedium
                                                    ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w600)),
                                            const SizedBox(height: 4),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: kAccent.withValues(alpha: 0.3),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Text(insight['category'],
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelSmall
                                                      ?.copyWith(
                                                          color: kAccent)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.green.withValues(alpha: 0.3),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text('${insight['confidence']}%',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(
                                                    color: Colors.green,
                                                    fontWeight:
                                                        FontWeight.w600)),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(insight['description'],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              color: kTextMuted, height: 1.4)),
                                ],
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _protocolSection(BuildContext context, bool isWide) {
    final items = [
      (
        'AI-Powered Intelligence',
        'VITAL leverages advanced AI to form a decentralized intelligence network that rewards users for participation and data contribution.',
        Icons.smart_toy_outlined
      ),
      (
        'Blockchain Security',
        'Built on secure blockchain technology for transparent, immutable, and decentralized operations with strong cryptography.',
        Icons.shield_outlined
      ),
      (
        'Sustainable Growth',
        'Tokenomics align long-term value through deflationary mechanics and utility-driven demand across the ecosystem.',
        Icons.trending_up
      ),
    ];
    return _labeledGroup(
      context,
      label: 'VITAL Protocol',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: items
            .map((e) => _featureCard(
                  context,
                  width: isWide ? 480 : double.infinity,
                  icon: e.$3,
                  title: e.$1,
                  body: e.$2,
                ))
            .toList(),
      ),
    );
  }

  Widget _securityGrowth(BuildContext context, bool isWide) {
    final tiles = [
      (
        'Blockchain Security',
        'Built on secure blockchain technology, VITAL ensures transparent, immutable, and decentralized operations with military‑grade encryption.',
        Icons.verified_user_outlined
      ),
      (
        'Sustainable Growth',
        'Our tokenomics model ensures long‑term value appreciation through deflationary mechanisms and utility‑driven demand.',
        Icons.auto_graph_outlined
      ),
    ];
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: tiles
          .map((t) => _featureCard(
                context,
                width: isWide ? 580 : double.infinity,
                icon: t.$3,
                title: t.$1,
                body: t.$2,
              ))
          .toList(),
    );
  }

  Widget _tokenomics(BuildContext context, bool isWide) {
    final items = [
      (
        'Total Supply',
        '1,000,000,000 VI',
        'Fixed supply with deflationary mechanisms'
      ),
      (
        'Airdrop Allocation',
        '200,000,000 VI',
        '20% reserved for community airdrops'
      ),
      (
        'Development Fund',
        '300,000,000 VI',
        '30% for platform development and partnerships'
      ),
      (
        'Liquidity Pool',
        '200,000,000 VI',
        '20% for DEX liquidity and market making'
      ),
      (
        'Team & Advisors',
        '100,000,000 VI',
        '10% for team, advisors, and early contributors'
      ),
    ];
    return _labeledGroup(
      context,
      label: 'Tokenomics',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: items
            .map((e) => _metricCard(
                  context,
                  width: isWide ? 520 : double.infinity,
                  title: e.$1,
                  value: e.$2,
                  caption: e.$3,
                ))
            .toList(),
      ),
    );
  }

  Widget _technology(BuildContext context, bool isWide) {
    final tech = [
      (
        'Smart Contracts',
        'Ethereum‑compatible contracts with gas optimization and multi‑signature security.',
        ['Gas Efficient', 'Multi‑Sig Security', 'Upgradeable']
      ),
      (
        'AI Integration',
        'Machine learning for user behavior analysis and reward optimization.',
        ['Behavioral Analysis', 'Predictive Modeling', 'Auto‑Optimization']
      ),
      (
        'Cross‑Chain Support',
        'Multi‑blockchain compatibility for broader accessibility and reduced transaction costs.',
        ['Ethereum', 'BSC', 'Polygon', 'Arbitrum']
      ),
    ];
    return _labeledGroup(
      context,
      label: 'Technology',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: tech
            .map((t) => _tagCard(
                  context,
                  width: isWide ? 600 : double.infinity,
                  title: t.$1,
                  body: t.$2,
                  tags: t.$3,
                ))
            .toList(),
      ),
    );
  }

  Widget _roadmap(BuildContext context, bool isWide) {
    final phases = [
      (
        'Phase 1',
        'Foundation',
        'In Progress',
        'Core platform development, smart contracts, and initial airdrop distribution.'
      ),
      (
        'Phase 2',
        'AI Integration',
        'Q1 2026',
        'Advanced AI features, user analytics, and intelligent reward distribution.'
      ),
      (
        'Phase 3',
        'Ecosystem Expansion',
        'Q2 2026',
        'DEX listing, partnerships, and cross‑chain integration.'
      ),
      (
        'Phase 4',
        'Global Adoption',
        'Q3 2026',
        'Web3 development, enterprise solutions, and global market expansion.'
      ),
    ];
    return _labeledGroup(
      context,
      label: 'Roadmap',
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: phases
            .map((p) => _phaseCard(
                  context,
                  width: isWide ? 560 : double.infinity,
                  phase: p.$1,
                  title: p.$2,
                  badge: p.$3,
                  body: p.$4,
                ))
            .toList(),
      ),
    );
  }

  Widget _labeledGroup(BuildContext context,
      {required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _featureCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String body,
      required double width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: ctaGradient(),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_awesome, color: Colors.black),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: kAccent),
                      const SizedBox(width: 8),
                      Text(title,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(body,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: kTextMuted)),
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget _metricCard(BuildContext context,
      {required String title,
      required String value,
      required String caption,
      required double width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: Colors.tealAccent)),
              const SizedBox(height: 6),
              Text(value,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(caption,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kTextMuted)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tagCard(BuildContext context,
      {required String title,
      required String body,
      required List<String> tags,
      required double width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(body,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kTextMuted)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: tags
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D2319),
                            border: Border.all(color: const Color(0xFF134D38)),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(t,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: Colors.greenAccent)),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _phaseCard(BuildContext context,
      {required String phase,
      required String title,
      required String badge,
      required String body,
      required double width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Text(phase,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(color: kTextMuted)),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF322A12),
                    border: Border.all(color: const Color(0xFF8B6F1A)),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(badge,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(color: const Color(0xFFF2CE4D))),
                ),
              ]),
              const SizedBox(height: 8),
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(body,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kTextMuted)),
            ],
          ),
        ),
      ),
    );
  }
}
