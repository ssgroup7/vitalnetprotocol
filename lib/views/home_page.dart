import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../widgets/page_container.dart';
import '../services/ai_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _aiController;
  late final AnimationController _pulseController;
  late final Animation<double> _fadeIn;
  late final Animation<double> _slideUp;
  late final Animation<double> _pulse;

  final AiService _aiService = AiService();
  Map<String, dynamic>? _aiInsights;
  List<Map<String, dynamic>>? _aiRecommendations;
  bool _isAiLoading = true;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 18))
          ..repeat();

    _aiController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));

    _pulseController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);

    _fadeIn = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _aiController, curve: Curves.easeOut));

    _slideUp = Tween<double>(begin: 50.0, end: 0.0)
        .animate(CurvedAnimation(parent: _aiController, curve: Curves.easeOut));

    _pulse = Tween<double>(begin: 0.8, end: 1.2).animate(
        CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    _loadAiData();
  }

  @override
  void dispose() {
    _controller.dispose();
    _aiController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _loadAiData() async {
    await _aiService.simulateAiProcessing();
    if (mounted) {
      setState(() {
        _aiInsights = _aiService.getMarketInsights();
        _aiRecommendations = _aiService.getPersonalizedRecommendations();
        _isAiLoading = false;
      });
      _aiController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 1000;

    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _heroSection(context, isWide),
            const SizedBox(height: 28),
            _aiInsightsSection(context, isWide),
            const SizedBox(height: 28),
            _statsRow(context, isWide),
            const SizedBox(height: 40),
            _howItWorks(context, isWide),
            const SizedBox(height: 40),
            _aiRecommendationsSection(context, isWide),
          ],
        ),
      ),
    );
  }

  Widget _heroSection(BuildContext context, bool isWide) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            kSurface.withValues(alpha: 0.3),
            kSurface.withValues(alpha: 0.3)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1E2635)),
        boxShadow: [
          BoxShadow(
              color: kPrimary.withValues(alpha: 0.3),
              blurRadius: 22,
              spreadRadius: 0,
              offset: const Offset(0, 10)),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: isWide ? 40 : 20, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            AnimatedBuilder(
              animation: _pulse,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulse.value,
                  child: Container(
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
                    child: Image.asset('assets/vi.png', width: 48, height: 48),
                  ),
                );
              },
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Vital Network',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(letterSpacing: 0.5)),
                Row(
                  children: [
                    Icon(Icons.auto_awesome, size: 16, color: kAccent),
                    const SizedBox(width: 4),
                    Text('AI-Powered Platform',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: kAccent)),
                  ],
                ),
              ],
            ),
          ]),
          const SizedBox(height: 14),
          ShaderMask(
            shaderCallback: (r) =>
                const LinearGradient(colors: [kTextMain, kAccent])
                    .createShader(r),
            child: Text(
              'Claim the Future Web3 Airdrops',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Discover, verify, and claim token airdrops safely — all in one place.',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: kTextMuted, height: 1.4),
          ),
          const SizedBox(height: 22),
          FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                GradientButton(
                  onPressed: _onDownloadApk,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.download, size: 18),
                      SizedBox(width: 8),
                      Text('Download Vital Network')
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onDownloadApk() async {
    try {
      // Download from GitHub releases
      final uri = Uri.parse('https://github.com/ssgroup7/vitalnetprotocol/releases/download/v1.0.0/Vital.apk');
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (e) {
      print('Error launching download URL: $e');
    }
    
    // Fallback: Open GitHub releases page
    try {
      final releasesUri = Uri.parse('https://github.com/ssgroup7/vitalnetprotocol/releases');
      if (await canLaunchUrl(releasesUri)) {
        await launchUrl(releasesUri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (e) {
      print('Error launching releases page: $e');
    }
    
    // Show instructions if both fail
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Download Vital Network APK'),
          content: const Text(
            'Unable to open download link. Please visit our GitHub releases page manually:\n\n'
            'https://github.com/ssgroup7/vitalnetprotocol/releases',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Widget _statsRow(BuildContext context, bool isWide) {
    // Calculate simple 1% daily growth from fixed start values
    final start = DateTime(2025, 1, 1);
    final days = DateTime.now().difference(start).inDays.clamp(0, 100000);
    int grow(num base) => (base * math.pow(1.01, days)).round();

    final todayRegister = grow(120);
    final totalRegister = grow(1200);

    final stats = [
      ('Today Register', todayRegister.toString(), Icons.person_add_alt),
      ('Total Register', totalRegister.toString(), Icons.groups_3),
    ];
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: stats
          .map((e) => _statCard(
                context,
                title: e.$1,
                value: e.$2,
                icon: e.$3,
                width: isWide ? 360 : double.infinity,
              ))
          .toList(),
    );
  }

  Widget _statCard(BuildContext context,
      {required String title,
      required String value,
      required IconData icon,
      required double width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: ctaGradient(),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: Colors.black),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: kTextMuted)),
                      const SizedBox(height: 4),
                      Text(value,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                    ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _aiInsightsSection(BuildContext context, bool isWide) {
    if (_isAiLoading) {
      return Container(
        height: 120,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: kAccent),
              const SizedBox(height: 12),
              Text('AI is analyzing market data...',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: kTextMuted)),
            ],
          ),
        ),
      );
    }

    return FadeTransition(
      opacity: _fadeIn,
      child: Transform.translate(
        offset: Offset(0, _slideUp.value),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                kAccent.withValues(alpha: 0.3),
                kPrimary.withValues(alpha: 0.3),
              ],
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
                  Text('AI Market Insights',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: kAccent.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('LIVE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: kAccent, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_aiInsights != null) ...[
                Text(_aiInsights!['primary'],
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: (_aiInsights!['secondary'] as List)
                      .map((insight) => Text('• $insight',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: kTextMuted)))
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _howItWorks(BuildContext context, bool isWide) {
    final steps = _aiService.getSmartExplanations();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How It Works', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: steps
              .map((step) => SizedBox(
                    width: isWide ? 380 : double.infinity,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    gradient: ctaGradient(),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(step['icon'],
                                      color: Colors.black, size: 24),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(step['title'],
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600)),
                                      const SizedBox(height: 4),
                                      Text(step['aiFeature'],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(color: kAccent)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(step['description'],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: kTextMuted, height: 1.4)),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              children: (step['benefits'] as List<String>)
                                  .map((benefit) => Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: kAccent.withValues(alpha: 0.3),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color: kAccent.withValues(
                                                  alpha: 0.3)),
                                        ),
                                        child: Text(benefit,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(color: kAccent)),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _aiRecommendationsSection(BuildContext context, bool isWide) {
    if (_aiRecommendations == null) return const SizedBox.shrink();

    return FadeTransition(
      opacity: _fadeIn,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: kAccent),
              const SizedBox(width: 8),
              Text('AI-Powered Features',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: _aiRecommendations!
                .map((rec) => SizedBox(
                      width: isWide ? 360 : double.infinity,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      gradient: ctaGradient(),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Icon(rec['icon'],
                                        color: Colors.black, size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(rec['title'],
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                    fontWeight:
                                                        FontWeight.w600)),
                                        const SizedBox(height: 4),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color:
                                                kAccent.withValues(alpha: 0.3),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(rec['category'],
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelSmall
                                                  ?.copyWith(color: kAccent)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.green.withValues(alpha: 0.3),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text('${rec['confidence']}%',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                                color: Colors.green,
                                                fontWeight: FontWeight.w600)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(rec['description'],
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
    );
  }
}

// Background animation moved to global VitalFloatingBackground in shell scaffold.
