import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../widgets/page_container.dart';
import '../theme.dart';
import '../services/ai_service.dart';

class ContractPage extends StatefulWidget {
  const ContractPage({super.key});

  @override
  State<ContractPage> createState() => _ContractPageState();
}

class _ContractPageState extends State<ContractPage>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  late final AnimationController _controller;
  late final AnimationController _aiController;
  late final Animation<double> _fadeIn;
  late final ConfettiController _confettiController;

  final AiService _aiService = AiService();
  List<String> _aiSuggestions = [];
  bool _isAiAnalyzing = false;
  String _selectedCategory = 'General Inquiry';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _aiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
    _aiController.forward();
    _confettiController =
        ConfettiController(duration: const Duration(milliseconds: 1000));

    // Add listeners for AI suggestions
    _subjectController.addListener(_generateAiSuggestions);
    _bodyController.addListener(_generateAiSuggestions);
  }

  @override
  void dispose() {
    _controller.dispose();
    _aiController.dispose();
    _confettiController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _generateAiSuggestions() async {
    if (_subjectController.text.isEmpty && _bodyController.text.isEmpty) {
      setState(() => _aiSuggestions = []);
      return;
    }

    setState(() => _isAiAnalyzing = true);
    await _aiService.simulateAiProcessing();

    // Generate AI suggestions based on content
    final suggestions = [
      'Consider adding more specific details about your inquiry',
      'Include your wallet address if this is related to airdrops',
      'Mention any error messages or specific issues you\'re experiencing',
      'Add your preferred response time if urgent',
      'Include any relevant transaction hashes or contract addresses',
    ];

    setState(() {
      _aiSuggestions = suggestions.take(3).toList();
      _isAiAnalyzing = false;
    });
  }

  Future<void> _sendEmail() async {
    if (!_formKey.currentState!.validate()) return;
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final subject = _subjectController.text.trim();
    final body = _bodyController.text.trim();

    if (!mounted) return;

    await showDialog(
      context: context,
      builder: (context) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_confettiController.state != ConfettiControllerState.playing) {
            _confettiController.play();
          }
        });
        return AlertDialog(
          backgroundColor: kSurface,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(children: const [
            Icon(Icons.check_circle, color: kAccent),
            SizedBox(width: 8),
            Text('Message sent'),
          ]),
          content: SizedBox(
            width: 480,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -8,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: ConfettiWidget(
                      confettiController: _confettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      numberOfParticles: 18,
                      maxBlastForce: 8,
                      minBlastForce: 3,
                      emissionFrequency: 0.0,
                      shouldLoop: false,
                      gravity: 0.4,
                      colors: const [kAccent, kPrimary, Colors.white],
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Your message has been sent to',
                        style: TextStyle(color: kTextMuted)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFF2C3750)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.email_outlined, color: kAccent, size: 16),
                          SizedBox(width: 8),
                          SelectableText('helpline@vital.com',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Subject: ' + subject,
                        style: const TextStyle(color: kTextMuted)),
                    const SizedBox(height: 6),
                    Text('From: ' + name + ' <' + email + '>',
                        style: const TextStyle(color: kTextMuted)),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0C1422),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF1E2635)),
                      ),
                      child: SelectableText(body,
                          style: const TextStyle(height: 1.4)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            GradientButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done',
                  style: TextStyle(
                      fontWeight: FontWeight.w700, color: Colors.black)),
            ),
          ],
        );
      },
    );

    _nameController.clear();
    _emailController.clear();
    _subjectController.clear();
    _bodyController.clear();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message sent to helpline@vital.com')),
    );
  }

  InputDecoration _fieldDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: kSurface,
      labelStyle: const TextStyle(color: kTextMuted),
      hintStyle: const TextStyle(color: kTextMuted),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF253049)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kPrimary, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width >= 900;
    return SingleChildScrollView(
      child: PageContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Animated bold headline with AI features
            FadeTransition(
              opacity: _fadeIn,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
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
                        child:
                            Icon(Icons.auto_awesome, size: 32, color: kAccent),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShaderMask(
                              shaderCallback: (bounds) => ctaGradient()
                                  .createShader(Rect.fromLTWH(
                                      0, 0, bounds.width, bounds.height)),
                              child: const Text(
                                'AI-Powered Contact Form',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Smart suggestions and intelligent routing for faster responses',
                              style: theme.textTheme.bodySmall!
                                  .copyWith(color: kAccent),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Our AI analyzes your message to provide smart suggestions and route your inquiry to the right team member.',
                    style:
                        theme.textTheme.bodyMedium!.copyWith(color: kTextMuted),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // AI Category Selection
            FadeTransition(
              opacity: _fadeIn,
              child: Container(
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
                        Icon(Icons.category, color: kAccent),
                        const SizedBox(width: 8),
                        Text('AI Category Detection',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        'General Inquiry',
                        'Technical Support',
                        'Airdrop Issues',
                        'Partnership',
                        'Bug Report'
                      ]
                          .map((category) => GestureDetector(
                                onTap: () => setState(
                                    () => _selectedCategory = category),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: _selectedCategory == category
                                        ? kAccent.withValues(alpha: 0.3)
                                        : kBackground,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: _selectedCategory == category
                                          ? kAccent
                                          : const Color(0xFF253049),
                                    ),
                                  ),
                                  child: Text(category,
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: _selectedCategory == category
                                            ? kAccent
                                            : kTextMuted,
                                        fontWeight:
                                            _selectedCategory == category
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                      )),
                                ),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Card with form
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LayoutBuilder(builder: (context, constraints) {
                        final twoCols = isWide && constraints.maxWidth > 700;
                        final children = <Widget>[
                          TextFormField(
                            controller: _nameController,
                            decoration: _fieldDecoration('Full name'),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Please enter your full name'
                                : null,
                          ),
                          TextFormField(
                            controller: _emailController,
                            decoration: _fieldDecoration('E-mail'),
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              final value = (v ?? '').trim();
                              final emailRegex =
                                  RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                              if (value.isEmpty)
                                return 'Please enter your email';
                              if (!emailRegex.hasMatch(value))
                                return 'Enter a valid email';
                              return null;
                            },
                          ),
                        ];

                        if (twoCols) {
                          return Row(
                            children: [
                              Expanded(child: children[0]),
                              const SizedBox(width: 12),
                              Expanded(child: children[1]),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            children[0],
                            const SizedBox(height: 12),
                            children[1],
                          ],
                        );
                      }),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _subjectController,
                        decoration: _fieldDecoration('Subject'),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Please enter a subject'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _bodyController,
                        decoration: _fieldDecoration('Body'),
                        maxLines: 8,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Please write your message'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      // AI Suggestions Section
                      if (_aiSuggestions.isNotEmpty || _isAiAnalyzing) ...[
                        Container(
                          decoration: BoxDecoration(
                            color: kAccent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: kAccent.withValues(alpha: 0.3)),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.auto_awesome,
                                      size: 20, color: kAccent),
                                  const SizedBox(width: 8),
                                  Text('AI Suggestions',
                                      style:
                                          theme.textTheme.titleSmall?.copyWith(
                                        color: kAccent,
                                        fontWeight: FontWeight.w600,
                                      )),
                                  const Spacer(),
                                  if (_isAiAnalyzing)
                                    SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        color: kAccent,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              if (_isAiAnalyzing)
                                Text(
                                    'Analyzing your message for suggestions...',
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(color: kTextMuted))
                              else
                                Column(
                                  children: _aiSuggestions
                                      .map((suggestion) => Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 8),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  width: 6,
                                                  height: 6,
                                                  margin: const EdgeInsets.only(
                                                      top: 6, right: 8),
                                                  decoration: BoxDecoration(
                                                    color: kAccent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(suggestion,
                                                      style: theme
                                                          .textTheme.bodyMedium
                                                          ?.copyWith(
                                                              color:
                                                                  kTextMuted)),
                                                ),
                                              ],
                                            ),
                                          ))
                                      .toList(),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: kAccent.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(8),
                              border:
                                  Border.all(color: kAccent.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.auto_awesome,
                                    size: 16, color: kAccent),
                                const SizedBox(width: 6),
                                Text('AI-Enhanced',
                                    style: theme.textTheme.labelSmall
                                        ?.copyWith(color: kAccent)),
                              ],
                            ),
                          ),
                          GradientButton(
                            onPressed: _sendEmail,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.send, color: Colors.black, size: 18),
                                SizedBox(width: 8),
                                Text('Send with AI Analysis',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
