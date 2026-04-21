import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';
import 'package:shimmer/shimmer.dart';

void main() {
  runApp(const IdhayamApp());
}

class IdhayamApp extends StatefulWidget {
  const IdhayamApp({super.key});

  @override
  State<IdhayamApp> createState() => _IdhayamAppState();
}

class _IdhayamAppState extends State<IdhayamApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Idhayam App',
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F9FE),
        primaryColor: const Color(0xFF7B61FF),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1129),
        primaryColor: const Color(0xFF7B61FF),
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      ),
      home: IdhayamScreen(onToggleTheme: toggleTheme),
    );
  }
}

// ---------------- MODELS ----------------

class Branch {
  final String id;
  final String name;
  final String hub;
  final String territory;
  final String gst;

  Branch({
    required this.id,
    required this.name,
    required this.hub,
    required this.territory,
    required this.gst,
  });
}

class DashboardModule {
  final int id;
  final String label;
  final Widget icon;
  final Color color;

  DashboardModule({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
  });
}

class ProductPrice {
  final int id;
  final String name;
  final String price;
  final String tax;
  final String mrp;
  final String category;

  ProductPrice({
    required this.id,
    required this.name,
    required this.price,
    required this.tax,
    required this.mrp,
    required this.category,
  });
}

class DiscountScheme {
  final int id;
  final String title;
  final String code;
  final String customerType;

  const DiscountScheme({
    required this.id,
    required this.title,
    required this.code,
    required this.customerType,
  });
}

class ReportItem {
  final int id;
  final String title;
  final String description;
  final String tag;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const ReportItem({
    required this.id,
    required this.title,
    required this.description,
    required this.tag,
    required this.icon,
    required this.color,
    required this.bgColor,
  });
}

class BankDetail {
  final String label;
  final String value;

  const BankDetail({required this.label, required this.value});
}

class ContactItem {
  final String type;
  final String name;
  final String phone;
  final IconData icon;
  final Color themeColor;

  const ContactItem({
    required this.type,
    required this.name,
    required this.phone,
    required this.icon,
    required this.themeColor,
  });
}

class Product {
  final String id;
  final String name;
  final double price;
  final double mrp;
  final String unit;
  final String category;
  int boxQty;
  int pcsQty;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.mrp,
    required this.unit,
    required this.category,
    this.boxQty = 0,
    this.pcsQty = 0,
  });
}

final List<Branch> branches = [
  Branch(
    id: '1',
    name: 'SRI VELMURUGAN TRADERS-Tiruppur',
    hub: 'Salem',
    territory: 'VRM - SLM',
    gst: '33AEOFS3091P1ZB',
  ),
  Branch(
    id: '2',
    name: 'MUTHURAJA FOOD PRODUCTS-Coimbatore',
    hub: 'TIRUCHENGODE',
    territory: 'VRM - TCG',
    gst: '33ALIPK5415A2ZN',
  ),
  Branch(
    id: '3',
    name: 'SRI VELMURUGAN TRADERS-Tiruppur',
    hub: 'TIRUCHENGODE',
    territory: 'VRM - TCG',
    gst: '33AEOFS3091P1ZB',
  ),
  Branch(
    id: '4',
    name: 'E.V.R.ENTERPRISESS-MYLAPORE',
    hub: 'Chennai',
    territory: 'VRM - CHN',
    gst: '33AEOFS3091P1ZB',
  ),
];

// ---------------- SCREENS & WIDGETS ----------------

class IdhayamScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const IdhayamScreen({super.key, required this.onToggleTheme});

  @override
  State<IdhayamScreen> createState() => _IdhayamScreenState();
}

class _IdhayamScreenState extends State<IdhayamScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Auto-navigate after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LoginScreen(onToggleTheme: widget.onToggleTheme),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7B61FF).withOpacity(0.2),
                          offset: const Offset(0, 10),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                      border: Border.all(color: const Color(0xFFF0F0F0)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: Image.asset(
                        'assets/idhayam_logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Column(
                  children: [
                    Text(
                      'IDHAYAM',
                      style: GoogleFonts.montserrat(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : const Color(0xFF4A4A4A),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: const Color(0xFF9E9E9E),
                        ),
                        children: const [
                          TextSpan(text: 'Say Idhayam '),
                          TextSpan(
                            text: '❤️',
                            style: TextStyle(color: Colors.red),
                          ),
                          TextSpan(text: ' Spell Health'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LoginScreen(
                                onToggleTheme: widget.onToggleTheme,
                              )),
                    );
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7B61FF).withOpacity(0.3),
                          offset: const Offset(0, 6),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'DISTRIBUTOR PORTAL',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.8,
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: isDark ? const Color(0xFF1A1E3D) : const Color(0xFFE0E0E0),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              FractionallySizedBox(
                                widthFactor: _progressAnimation.value,
                                child: Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)],
                                    ),
                                    borderRadius: BorderRadius.circular(3),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(0xFF7B61FF).withOpacity(0.4),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Loading...',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF9E9E9E),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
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

// ---------------- LOGIN SCREEN ----------------

enum LoginStep { pan, mobile, otp }

class LoginScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const LoginScreen({super.key, required this.onToggleTheme});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  LoginStep _currentStep = LoginStep.pan;
  final TextEditingController _panController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  final List<String> _otp = ['', '', '', '', '', ''];
  int _timerValue = 11;
  Timer? _timer;
  int _selectedMobileIndex = 0;

  final List<String> _linkedMobiles = [
    '******4560',
    '******8912',
    '******3345',
    '******5567',
  ];

  @override
  void dispose() {
    _timer?.cancel();
    _panController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _timerValue = 11);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerValue > 0) {
        setState(() => _timerValue--);
      } else {
        _timer?.cancel();
      }
    });
  }

  void _handlePanChange(String value) {
    setState(() {
      _panController.text = value.toUpperCase();
      _panController.selection = TextSelection.fromPosition(
          TextPosition(offset: _panController.text.length));
    });
  }

  void _goToMobile() {
    setState(() {
      _currentStep = LoginStep.mobile;
    });
  }

  void _goToOtp() {
    setState(() {
      _currentStep = LoginStep.otp;
    });
    _startTimer();
  }

  void _goToPan() {
    setState(() {
      _currentStep = LoginStep.pan;
    });
    _timer?.cancel();
  }

  void _handleOtpChange(String value) {
    setState(() {
      for (int i = 0; i < 6; i++) {
        if (i < value.length) {
          _otp[i] = value[i];
        } else {
          _otp[i] = '';
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1A1E3D)
                            : const Color(0xFFF0EEFF),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(LucideIcons.building2,
                              size: 12, color: Color(0xFF7B61FF)),
                          const SizedBox(width: 8),
                          Text(
                            'Distributor Portal',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF7B61FF),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: widget.onToggleTheme,
                      icon: Icon(
                        isDark ? LucideIcons.sun : LucideIcons.moon,
                        size: 20,
                        color: isDark ? Colors.yellow : Colors.orange,
                      ),
                      style: IconButton.styleFrom(
                        fixedSize: const Size(44, 44),
                        backgroundColor: isDark
                            ? const Color(0xFF1A1E3D)
                            : Colors.white,
                        shadowColor: isDark ? Colors.black : Colors.black12,
                        elevation: 10,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome back! 👋',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sign in to your Idhayam account',
                style: TextStyle(
                  color: Color(0xFF8E8E93),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: Container(
                  key: ValueKey(_currentStep),
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                    borderRadius: BorderRadius.circular(35),
                    border: isDark
                        ? null
                        : Border.all(color: Colors.grey.withOpacity(0.05)),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withOpacity(0.3)
                            : const Color(0xFF7B61FF).withOpacity(0.1),
                        offset: const Offset(0, 15),
                        blurRadius: 30,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildStepIndicator('1 PAN', _currentStep == LoginStep.pan, isDark),
                          _buildDivider(isDark),
                          _buildStepIndicator('2 LINK', _currentStep == LoginStep.mobile, isDark),
                          _buildDivider(isDark),
                          _buildStepIndicator('3 OTP', _currentStep == LoginStep.otp, isDark),
                        ],
                      ),
                      const SizedBox(height: 40),
                      if (_currentStep == LoginStep.pan)
                        _buildPanStep(isDark)
                      else if (_currentStep == LoginStep.mobile)
                        _buildMobileStep(isDark)
                      else
                        _buildOtpStep(isDark),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.5),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'v6.7 • Idhayam Distributor',
                  style: TextStyle(
                    color: Color(0xFFC7C7CC),
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Container(
      width: 24,
      height: 1,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: isDark ? Colors.grey[700] : Colors.grey[200],
    );
  }

  Widget _buildStepIndicator(String label, bool isActive, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF7B61FF)
            : (isDark ? const Color(0xFF2A2F55) : const Color(0xFFF3F3F3)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive
              ? Colors.white
              : (isDark ? Colors.grey[500] : const Color(0xFFC7C7CC)),
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildPanStep(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter PAN',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xFF1A1C3D),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Your Permanent Account Number',
          style: TextStyle(color: Color(0xFF8E8E93)),
        ),
        const SizedBox(height: 32),
        Text(
          'PAN NUMBER',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
            color: isDark ? Colors.grey[400] : const Color(0xFF1A1C3D),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF252A4D) : const Color(0xFFF8F9FE),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.transparent),
          ),
          child: Row(
            children: [
              const Icon(LucideIcons.creditCard, color: Color(0xFF7B61FF), size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _panController,
                  onChanged: _handlePanChange,
                  maxLength: 10,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    letterSpacing: 2,
                    color: isDark ? Colors.white : const Color(0xFF1A1C3D),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'ABCDE1234F',
                    counterText: '',
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Format: AAAAA9999A',
          style: TextStyle(color: Color(0xFFC7C7CC), fontSize: 12),
        ),
        const SizedBox(height: 32),
        _buildGradientButton(
          'Find Linked Mobiles',
          [const Color(0xFF7B61FF), const Color(0xFFFF7EB3)],
          LucideIcons.arrowRight,
          _goToMobile,
        ),
      ],
    );
  }

  Widget _buildMobileStep(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Mobile',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Linked to ${_panController.text}',
                  style: const TextStyle(color: Color(0xFF8E8E93)),
                ),
              ],
            ),
            IconButton(
              onPressed: _goToPan,
              icon: const Icon(LucideIcons.edit3, color: Color(0xFF7B61FF)),
              style: IconButton.styleFrom(
                backgroundColor: isDark ? const Color(0xFF252A4D) : const Color(0xFFF8F9FE),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        ...List.generate(_linkedMobiles.length, (index) {
          final isSelected = _selectedMobileIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedMobileIndex = index),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF7B61FF).withOpacity(0.1)
                    : (isDark ? const Color(0xFF252A4D) : const Color(0xFFF8F9FE)),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? const Color(0xFF7B61FF) : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? const Color(0xFF7B61FF) : const Color(0xFFC7C7CC),
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF7B61FF),
                              ),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    _linkedMobiles[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? const Color(0xFF7B61FF)
                          : (isDark ? Colors.white : Colors.black87),
                    ),
                  ),
                  const Spacer(),
                  const Icon(LucideIcons.smartphone, size: 18, color: Color(0xFFC7C7CC)),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 24),
        _buildGradientButton(
          'Send OTP',
          [const Color(0xFF7B61FF), const Color(0xFFFF7EB3)],
          LucideIcons.send,
          _goToOtp,
        ),
      ],
    );
  }

  Widget _buildOtpStep(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Verify OTP',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color(0xFF1A1C3D),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Code sent to your mobile',
          style: TextStyle(color: Color(0xFF8E8E93), fontSize: 16),
        ),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF7B61FF), style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'Test Code: 857940',
              style: TextStyle(
                color: Color(0xFF7B61FF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF252A4D) : const Color(0xFFF8F9FE),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(LucideIcons.smartphone, size: 22, color: isDark ? Colors.white : Colors.black),
              const SizedBox(width: 16),
              Text(
                _linkedMobiles[_selectedMobileIndex],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7B61FF),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Stack(
          children: [
            Opacity(
              opacity: 0,
              child: TextField(
                controller: _otpController,
                onChanged: _handleOtpChange,
                keyboardType: TextInputType.number,
                maxLength: 6,
                autofocus: true,
                decoration: const InputDecoration(counterText: ''),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _otp.map((digit) => _buildOtpDigit(digit, isDark)).toList(),
            ),
          ],
        ),
        const SizedBox(height: 32),
        _buildGradientButton(
          'Verify & Login',
          [const Color(0xFF34D399), const Color(0xFF10B981)],
          LucideIcons.check,
          () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const BranchSelectionScreen()));
          },
          shadowColor: Colors.green.withOpacity(0.2),
        ),
        const SizedBox(height: 32),
        Center(
          child: Column(
            children: [
              Text(
                'Resend OTP in ${_timerValue}s',
                style: const TextStyle(color: Color(0xFF8E8E93), fontSize: 15),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _goToPan,
                child: const Text(
                  '← Change PAN Number',
                  style: TextStyle(
                    color: Color(0xFF8E8E93),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOtpDigit(String digit, bool isDark) {
    return Container(
      width: 44,
      height: 55,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF252A4D) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF7B61FF), width: 1.5),
      ),
      child: Center(
        child: Text(
          digit,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildGradientButton(String label, List<Color> colors, IconData icon, VoidCallback onPressed, {Color? shadowColor}) {
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? const Color(0xFF7B61FF).withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(width: 12),
            Icon(icon, size: 20, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

// ---------------- BRANCH SELECTION SCREEN ----------------

class BranchSelectionScreen extends StatefulWidget {
  const BranchSelectionScreen({super.key});

  @override
  State<BranchSelectionScreen> createState() => _BranchSelectionScreenState();
}

class _BranchSelectionScreenState extends State<BranchSelectionScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  void _simulateLoading() {
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 80, bottom: 48, left: 32, right: 32),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7B61FF), Color(0xFF1E88E5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Branch',
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose your operating branch to continue',
                  style: GoogleFonts.poppins(
                    color: const Color(0xFFE3F2FD),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? _buildShimmerList(isDark)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    itemCount: branches.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
                        },
                        child: _buildBranchCard(branches[index], isDark),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: Text(
              "Can't find your branch? Contact your administrator.",
              style: TextStyle(
                color: isDark ? Colors.grey[500] : Colors.grey[400],
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBranchCard(Branch branch, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B61FF).withOpacity(0.08),
            offset: const Offset(0, 10),
            blurRadius: 15,
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.withOpacity(0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  branch.name,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF1A1C3D),
                    height: 1.2,
                  ),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF7B61FF),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7B61FF).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: const Icon(LucideIcons.arrowRight, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoRow(LucideIcons.building2, 'Hub', branch.hub, isDark),
          const SizedBox(height: 12),
          _buildInfoRow(LucideIcons.mapPin, 'Territory', branch.territory, isDark),
          const SizedBox(height: 12),
          _buildInfoRow(LucideIcons.fileText, 'GST', branch.gst, isDark, isMono: true),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, bool isDark, {bool isMono = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: isDark ? Colors.white30 : Colors.grey[300]),
            const SizedBox(width: 8),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
                color: isDark ? Colors.grey[500] : Colors.grey[400],
              ),
            ),
          ],
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            fontFamily: isMono ? 'monospace' : null,
            color: const Color(0xFF7B61FF),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerList(bool isDark) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: isDark ? const Color(0xFF1A1E3D) : Colors.grey[300]!,
          highlightColor: isDark ? const Color(0xFF2A2F55) : Colors.grey[100]!,
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        );
      },
    );
  }
}

// ---------------- DASHBOARD SCREEN ----------------

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  void _simulateLoading() {
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    });
  }
  final List<DashboardModule> modules = [
    DashboardModule(id: 1, label: 'Order Entry', icon: const Icon(LucideIcons.package, color: Color(0xFF78350F), size: 30), color: const Color(0xFFFEF3C7)),
    DashboardModule(id: 2, label: 'Discount Details', icon: const Icon(LucideIcons.tag, color: Colors.orange, size: 30), color: const Color(0xFFFFF7ED)),
    DashboardModule(id: 3, label: 'Price Details', icon: const Text('\$', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.green)), color: const Color(0xFFF0FDF4)),
    DashboardModule(id: 4, label: 'Reports', icon: const Icon(LucideIcons.barChart3, color: Colors.blue, size: 30), color: const Color(0xFFEFF6FF)),
    DashboardModule(id: 5, label: 'Inventory', icon: const Icon(LucideIcons.layoutDashboard, color: Colors.purple, size: 30), color: const Color(0xFFFAF5FF)),
    DashboardModule(id: 6, label: 'Customers', icon: const Icon(LucideIcons.user, color: Colors.pink, size: 30), color: const Color(0xFFFDF2F8)),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 260,
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 60, left: 24, right: 24),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset('assets/idhayam_logo.png', fit: BoxFit.contain),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('IDHAYAM', style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 1.2)),
                              Text('IDHAYAM MUTHURAJA', style: GoogleFonts.montserrat(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              Text('FOOD PRODUCTS-Coimatore', style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9), fontSize: 15, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(color: Colors.white12, shape: BoxShape.circle),
                        child: IconButton(icon: const Icon(LucideIcons.logOut, color: Colors.white), onPressed: () => Navigator.pop(context)),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -40),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        _buildStatusCard(LucideIcons.gem, 'Bank Details', 'View virtual account & payment info', const Color(0xFF7B61FF), const Color(0xFFEEF2FF), isDark, onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const BankDetailsScreen()));
                        }),
                        const SizedBox(height: 16),
                        _buildStatusCard(LucideIcons.truck, 'Live Tracking', 'Track currently invoiced vehicles', Colors.green, const Color(0xFFF0FDF4), isDark, onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const LiveTrackingScreen()));
                        }),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Main Modules', style: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1A1C3D))),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(8)),
                            child: const Text('6 ACTIVE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF7B61FF))),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _isLoading
                          ? _buildShimmerGrid(isDark)
                          : GridView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 1.0,
                              ),
                              itemCount: modules.length,
                              itemBuilder: (context, index) {
                                return _buildModuleItem(modules[index], isDark);
                              },
                            ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 90,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF13162F) : Colors.white.withOpacity(0.95),
                border: Border(top: BorderSide(color: isDark ? Colors.white10 : Colors.grey[100]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Icon(LucideIcons.layoutDashboard, color: Color(0xFF7B61FF)),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchScreen())),
                    child: const Icon(LucideIcons.search, color: Color(0xFFC7C7CC)),
                  ),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)]),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.gem, color: Colors.white),
                  ),
                  GestureDetector(
                     onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen())),
                    child: const Icon(LucideIcons.bell, color: Color(0xFFC7C7CC)),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactUsScreen())),
                    child: const Icon(LucideIcons.user, color: Color(0xFFC7C7CC)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(IconData icon, String title, String subtitle, Color iconColor, Color bgColor, bool isDark, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(color: const Color(0xFF7B61FF).withOpacity(0.1), offset: const Offset(0, 10), blurRadius: 20),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleItem(DashboardModule module, bool isDark) {
    return GestureDetector(
      onTap: () {
        if (module.id == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderEntryScreen()));
        } else if (module.id == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const DiscountDetailsScreen()));
        } else if (module.id == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PriceDetailsScreen()));
        } else if (module.id == 4) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportsScreen()));
        } else if (module.id == 5) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const StockReportScreen()));
        } else if (module.id == 6) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const CustomersScreen()));
        }
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
             BoxShadow(color: const Color(0xFF7B61FF).withOpacity(0.05), offset: const Offset(0, 10), blurRadius: 20),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(color: module.color, borderRadius: BorderRadius.circular(20)),
              child: Center(child: module.icon),
            ),
            const SizedBox(height: 12),
            Text(module.label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const Spacer(),
            const Icon(LucideIcons.chevronRight, size: 18, color: Color(0xFFF3F3F3)),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerGrid(bool isDark) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.0,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: isDark ? const Color(0xFF1A1E3D) : Colors.grey[300]!,
          highlightColor: isDark ? const Color(0xFF2A2F55) : Colors.grey[100]!,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        );
      },
    );
  }
}

// ---------------- ORDER ENTRY SCREEN ----------------

class OrderEntryScreen extends StatefulWidget {
  const OrderEntryScreen({super.key});

  @override
  State<OrderEntryScreen> createState() => _OrderEntryScreenState();
}

class _OrderEntryScreenState extends State<OrderEntryScreen> {
  final List<Product> _products = [
    Product(id: '1', name: 'Sesame Oil - 15 LT. TIN', price: 3450, mrp: 3800, unit: 'Pcs', category: 'SESAME OIL'),
    Product(id: '2', name: 'Sesame Oil - 5 LT. CAN', price: 1250, mrp: 1400, unit: 'Pcs', category: 'SESAME OIL'),
    Product(id: '3', name: 'Sesame Oil - 1 LT. POUCH', price: 280, mrp: 310, unit: 'Pcs', category: 'SESAME OIL'),
    Product(id: '4', name: 'Sesame Oil - 500 ML POUCH', price: 145, mrp: 165, unit: 'Pcs', category: 'SESAME OIL'),
  ];

  double _totalAmount = 0;
  int _totalItems = 0;

  void _updateTotals() {
    double total = 0;
    int items = 0;
    for (var product in _products) {
      if (product.boxQty > 0 || product.pcsQty > 0) {
        items += (product.boxQty + product.pcsQty);
        total += (product.boxQty + product.pcsQty) * product.price;
      }
    }
    setState(() {
      _totalAmount = total;
      _totalItems = items;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      body: Stack(
        children: [
          Column(
            children: [
              // 1. Header Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 60, bottom: 24, left: 16, right: 16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)]),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(LucideIcons.chevronLeft, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text('Order Entry', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 48), // Spacer
                  ],
                ),
              ),

              // 2. Search & Filter Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF13162F) : Colors.white,
                  border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.grey[100]!)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1A1E3D) : const Color(0xFFF3F3F3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(LucideIcons.search, color: Color(0xFFC7C7CC), size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  hintText: 'Search products...',
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(fontSize: 14),
                                ),
                                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE0E7FF)),
                      ),
                      child: Row(
                        children: const [
                          Text('ALL PRODUCTS', style: TextStyle(color: Color(0xFF7B61FF), fontSize: 11, fontWeight: FontWeight.w900)),
                          SizedBox(width: 4),
                          Icon(LucideIcons.chevronDown, size: 14, color: Color(0xFF7B61FF)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // 3. Main List Content
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  children: [
                    Row(
                      children: [
                        const Text('SESAME OIL', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                        const SizedBox(width: 12),
                        Expanded(child: Container(height: 1, color: Colors.grey[200])),
                      ],
                    ),
                    const SizedBox(height: 24),
                    ..._products.map((product) => _buildProductCard(product, isDark)).toList(),
                    const SizedBox(height: 100), // Space for checkout bar
                  ],
                ),
              ),
            ],
          ),

          // 4. Bottom Checkout Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF13162F) : Colors.white.withOpacity(0.9),
                border: Border(top: BorderSide(color: isDark ? Colors.white10 : Colors.grey[100]!)),
                boxShadow: [
                   BoxShadow(color: Colors.black.withOpacity(0.02), offset: const Offset(0, -10), blurRadius: 20),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('TOTAL ITEMS: $_totalItems', style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                      Text('₹$_totalAmount', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isDark ? Colors.white : const Color(0xFF1A1C3D))),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B61FF),
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: Row(
                      children: const [
                        Icon(LucideIcons.shoppingBag, size: 18, color: Colors.white),
                        SizedBox(width: 8),
                        Text('PROCEED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), offset: const Offset(0, 4), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(product.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.2)),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: isDark ? Colors.white10 : const Color(0xFFF3F3F3), borderRadius: BorderRadius.circular(6)),
                child: Text('Unit: ${product.unit}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('₹${product.price}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF7B61FF))),
              const SizedBox(width: 8),
              Text('MRP: ₹${product.mrp}', style: const TextStyle(fontSize: 12, color: Colors.grey, decoration: TextDecoration.lineThrough)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildCounter('BOX', product.boxQty, (val) => setState(() { product.boxQty = val; _updateTotals(); }), isDark)),
              const SizedBox(width: 16),
              Expanded(child: _buildCounter('PCS', product.pcsQty, (val) => setState(() { product.pcsQty = val; _updateTotals(); }), isDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounter(String label, int value, Function(int) onChange, bool isDark) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.0)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF13162F) : const Color(0xFFF3F3F3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => onChange(value > 0 ? value - 1 : 0),
                child: Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(color: isDark ? const Color(0xFF1A1E3D) : Colors.white, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(LucideIcons.minus, size: 16),
                ),
              ),
              Text('$value', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              GestureDetector(
                onTap: () => onChange(value + 1),
                child: Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(color: isDark ? const Color(0xFF1A1E3D) : Colors.white, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(LucideIcons.plus, size: 16),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------- PRICE DETAILS SCREEN ----------------

class PriceDetailsScreen extends StatefulWidget {
  const PriceDetailsScreen({super.key});

  @override
  State<PriceDetailsScreen> createState() => _PriceDetailsScreenState();
}

class _PriceDetailsScreenState extends State<PriceDetailsScreen> {
  final List<String> categories = ['All', 'Cooking Oil', 'Sugar & Salt', 'Flours', 'Spices', 'Grains', 'Dairy'];
  final List<ProductPrice> allProducts = [
    ProductPrice(id: 1, name: 'Sesame Oil 5 LT. CAN', price: '₹950.00', tax: '5%', mrp: '₹1,050.00', category: 'Cooking Oil'),
    ProductPrice(id: 2, name: 'Sunflower Oil 1 LT', price: '₹145.00', tax: '5%', mrp: '₹180.00', category: 'Cooking Oil'),
    ProductPrice(id: 3, name: 'Refined Sugar 5kg', price: '₹210.00', tax: '0%', mrp: '₹240.00', category: 'Sugar & Salt'),
    ProductPrice(id: 4, name: 'Himalayan Pink Salt', price: '₹45.00', tax: '0%', mrp: '₹60.00', category: 'Sugar & Salt'),
    ProductPrice(id: 5, name: 'Atta Whole Wheat 10kg', price: '₹420.00', tax: '0%', mrp: '₹480.00', category: 'Flours'),
    ProductPrice(id: 6, name: 'Turmeric Powder 500g', price: '₹85.00', tax: '5%', mrp: '₹110.00', category: 'Spices'),
    ProductPrice(id: 7, name: 'Basmati Rice 5kg', price: '₹550.00', tax: '0%', mrp: '₹650.00', category: 'Grains'),
    ProductPrice(id: 8, name: 'Cow Ghee 500ml', price: '₹320.00', tax: '12%', mrp: '₹380.00', category: 'Dairy'),
    ProductPrice(id: 9, name: 'Mustard Oil 1 LT', price: '₹165.00', tax: '5%', mrp: '₹195.00', category: 'Cooking Oil'),
  ];

  String activeCategory = 'All';
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    final filteredProducts = allProducts.where((p) {
      final matchesSearch = p.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory = activeCategory == 'All' || p.category == activeCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // Header Section
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 60, bottom: 80, left: 16, right: 16),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6D28D9), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 24),
                      onPressed: () => Navigator.pop(context),
                      style: IconButton.styleFrom(backgroundColor: Colors.white24, shape: const CircleBorder()),
                    ),
                    Column(
                      children: [
                        const Text(
                          'Price Details',
                          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Current distributor prices',
                          style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(width: 48), // Spacer
                  ],
                ),
              ),
              // Search Bar Overlapping
              Positioned(
                bottom: -24,
                left: 16,
                right: 16,
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: TextField(
                    onChanged: (val) => setState(() => searchQuery = val),
                    decoration: const InputDecoration(
                      hintText: 'Search products...',
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                      prefixIcon: Icon(LucideIcons.search, color: Colors.grey, size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 18),
                    ),
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Category Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: categories.map((cat) {
                final bool isActive = activeCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () => setState(() => activeCategory = cat),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? const Color(0xFF7C3AED) : (isDark ? const Color(0xFF1A1E3D) : Colors.white),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isActive ? const Color(0xFF7C3AED) : (isDark ? Colors.white12 : Colors.grey[200]!)),
                        boxShadow: isActive ? [BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: isActive ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[600]),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 24),

          // Table Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: const [
                Expanded(flex: 2, child: Text('PRODUCT', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5))),
                Expanded(child: Center(child: Text('PRICE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)))),
                Expanded(child: Center(child: Text('TAX %', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)))),
                Expanded(child: Align(alignment: Alignment.centerRight, child: Text('MRP', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5)))),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Product List
          Expanded(
            child: filteredProducts.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final p = filteredProducts[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black87)),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(color: const Color(0xFFF5F3FF), borderRadius: BorderRadius.circular(4)),
                                    child: Text(p.category, style: const TextStyle(color: Color(0xFF7C3AED), fontSize: 10, fontWeight: FontWeight.w600)),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(child: Center(child: Text(p.price, style: const TextStyle(fontSize: 14, color: Colors.grey)))),
                            Expanded(child: Center(child: Text(p.tax, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)))),
                            Expanded(child: Align(alignment: Alignment.centerRight, child: Text(p.mrp, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: isDark ? Colors.white : Colors.black)))),
                          ],
                        ),
                      );
                    },
                  )
                : const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(LucideIcons.info, size: 48, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('No products found', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
          ),

          // Bottom Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF13162F) : Colors.white,
              border: Border(top: BorderSide(color: isDark ? Colors.white10 : Colors.grey[100]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(LucideIcons.layoutDashboard, 'Price List', true),
                _buildNavItem(LucideIcons.package, 'Orders', false),
                _buildNavItem(LucideIcons.user, 'Profile', false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? const Color(0xFF7C3AED) : Colors.grey[400], size: 20),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? const Color(0xFF7C3AED) : Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// ---------------- DISCOUNT DETAILS SCREEN ----------------

class DiscountDetailsScreen extends StatelessWidget {
  const DiscountDetailsScreen({super.key});

  final List<DiscountScheme> schemes = const [
    DiscountScheme(id: 1, title: 'Target Discount', code: 'TD', customerType: 'CM'),
    DiscountScheme(id: 2, title: 'Special Discount', code: 'SD', customerType: 'CM'),
    DiscountScheme(id: 3, title: 'Quarterly Discount', code: 'QD', customerType: 'CM'),
    DiscountScheme(id: 4, title: 'Volume Discount', code: 'VD', customerType: 'CM'),
    DiscountScheme(id: 5, title: 'Promotional Scheme', code: 'PS', customerType: 'CM'),
    DiscountScheme(id: 6, title: 'Yearly Loyalty', code: 'YD', customerType: 'CM'),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FB),
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 60, bottom: 40, left: 24, right: 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6D28D9), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 24),
                          onPressed: () => Navigator.pop(context),
                          style: IconButton.styleFrom(backgroundColor: Colors.white24, shape: const CircleBorder()),
                        ),
                        const SizedBox(width: 48), // Spacer
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Discount Details',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Your current discount schemes',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),

              // Main List
              Expanded(
                child: schemes.isNotEmpty
                    ? ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                        itemCount: schemes.length,
                        itemBuilder: (context, index) {
                          return _buildDiscountCard(schemes[index], isDark);
                        },
                      )
                    : const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(LucideIcons.badgePercent, size: 64, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('No active discount schemes', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
              ),
            ],
          ),

          // Floating Action Button
          Positioned(
            bottom: 24,
            right: 24,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFF7C3AED),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8)),
                ],
              ),
              child: const Icon(LucideIcons.info, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountCard(DiscountScheme scheme, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
        boxShadow: [
           BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                scheme.title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1A1C3D)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFFFF1F2), borderRadius: BorderRadius.circular(20)),
                child: Text(
                  scheme.code,
                  style: const TextStyle(color: Color(0xFFE11D48), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.grey, fontSize: 13, fontStyle: FontStyle.italic),
              children: [
                const TextSpan(text: 'Customer Type: '),
                TextSpan(text: scheme.customerType, style: const TextStyle(fontWeight: FontWeight.bold, fontStyle: FontStyle.normal)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('VIEW DETAILS', style: TextStyle(color: Color(0xFF7C3AED), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                SizedBox(width: 4),
                Icon(LucideIcons.chevronDown, size: 14, color: Color(0xFF7C3AED)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- REPORTS SCREEN ----------------

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  final List<ReportItem> reports = const [
    ReportItem(
      id: 1,
      title: 'Account Copy',
      description: 'Full account statement as PDF',
      tag: 'PDF',
      icon: LucideIcons.fileText,
      color: Colors.blue,
      bgColor: Color(0xFFEFF6FF),
    ),
    ReportItem(
      id: 2,
      title: 'Sales Invoice',
      description: 'Detailed sales transactions',
      tag: 'List / PDF',
      icon: LucideIcons.receipt,
      color: Colors.pink,
      bgColor: Color(0xFFFDF2F8),
    ),
    ReportItem(
      id: 3,
      title: 'Stock Report',
      description: 'Current inventory status',
      tag: 'List',
      icon: LucideIcons.package,
      color: Colors.green,
      bgColor: Color(0xFFF0FDF4),
    ),
    ReportItem(
      id: 4,
      title: 'Credit Note',
      description: 'Outstanding credit details',
      tag: 'PDF',
      icon: LucideIcons.creditCard,
      color: Colors.orange,
      bgColor: Color(0xFFFFF7ED),
    ),
    ReportItem(
      id: 5,
      title: 'Order Details',
      description: 'Your complete order history',
      tag: 'List',
      icon: LucideIcons.shoppingBag,
      color: Colors.purple,
      bgColor: Color(0xFFF5F3FF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FB),
      body: Stack(
        children: [
          Column(
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 60, bottom: 48, left: 24, right: 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6D28D9), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 24),
                          onPressed: () => Navigator.pop(context),
                          style: IconButton.styleFrom(backgroundColor: Colors.white24, shape: const CircleBorder()),
                        ),
                        const SizedBox(width: 48), // Spacer
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Reports',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'View and download your reports',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),

              // White Content Area with Overlap
              Expanded(
                child: Transform.translate(
                  offset: const Offset(0, -24),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FB),
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                    ),
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                      children: [
                        Text(
                          'Available Reports',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: isDark ? Colors.white : const Color(0xFF111827),
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ...reports.map((report) => GestureDetector(
                          onTap: () {
                            if (report.id == 3) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const StockReportScreen()));
                            } else if (report.id == 2) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const SalesInvoiceScreen()));
                            } else if (report.id == 5) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderDetailsScreen()));
                            }
                          },
                          child: _buildReportCard(report, isDark),
                        )).toList(),
                        const SizedBox(height: 32),
                        
                        // Information Box
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1A1E3D) : const Color(0xFFF5F3FF),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: isDark ? Colors.white10 : const Color(0xFFE0E7FF)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(color: const Color(0xFFEDE9FE), borderRadius: BorderRadius.circular(12)),
                                child: const Icon(LucideIcons.info, size: 18, color: Color(0xFF6D28D9)),
                              ),
                              const SizedBox(width: 16),
                              const Expanded(
                                child: Text(
                                  'PDF reports can be downloaded and shared directly from your device. Detailed transaction logs are updated every 24 hours.',
                                  style: TextStyle(color: Color(0xFF6D28D9), fontSize: 12, fontStyle: FontStyle.italic, fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100), // Action space
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Floating Download Button
          Positioned(
            bottom: 32,
            right: 32,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF3F4FB)),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF6D28D9).withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: const Icon(LucideIcons.download, color: Color(0xFF6D28D9), size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(ReportItem report, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isDark ? report.bgColor.withOpacity(0.1) : report.bgColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(report.icon, color: report.color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report.title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1F2937)),
                ),
                Text(
                  report.description,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
                  ),
                  child: Text(
                    report.tag,
                    style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const Icon(LucideIcons.chevronRight, color: Colors.grey, size: 20),
        ],
      ),
    );
  }
}

// ---------------- BANK DETAILS SCREEN ----------------

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  final List<BankDetail> details = const [
    BankDetail(label: 'ACCOUNT NAME', value: 'V.R.Muthu & Brothers'),
    BankDetail(label: 'ACCOUNT NUMBER', value: '50200012345678'),
    BankDetail(label: 'IFSC CODE', value: 'HDFC0001234'),
    BankDetail(label: 'BRANCH', value: 'Cross Cut Road, Coimbatore'),
    BankDetail(label: 'ACCOUNT TYPE', value: 'Current Account'),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FB),
      body: Column(
        children: [
          // Header Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 40, left: 24, right: 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6D28D9), Color(0xFFEC4899)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.arrowLeft, color: Colors.white, size: 24),
                  onPressed: () => Navigator.pop(context),
                  style: IconButton.styleFrom(backgroundColor: Colors.white24, shape: const CircleBorder()),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bank Details', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    Text('Virtual account & payment info', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FB),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    // Warning Banner
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1B4B) : const Color(0xFFF5F3FF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isDark ? const Color(0xFF312E81) : const Color(0xFFEDE9FE)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(LucideIcons.alertCircle, color: Colors.amber, size: 18),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Always verify bank details before making any payment. Tap any field to copy.',
                              style: TextStyle(color: Color(0xFF6D28D9), fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Main Bank Card
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
                        ],
                        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[100]!),
                      ),
                      child: Column(
                        children: [
                          // Card Header
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white.withOpacity(0.02) : Colors.grey[50],
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 48, height: 48,
                                      decoration: BoxDecoration(color: isDark ? const Color(0xFF0F1129) : Colors.white, borderRadius: BorderRadius.circular(12)),
                                      child: const Icon(LucideIcons.building2, color: Color(0xFF6D28D9), size: 24),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('HDFC Bank Ltd', style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
                                        const Text('COIMBATORE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                                      ],
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: const Color(0xFFEDE9FE), borderRadius: BorderRadius.circular(20)),
                                  child: Row(
                                    children: [
                                      Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFF6D28D9), shape: BoxShape.circle)),
                                      const SizedBox(width: 6),
                                      const Text('ACTIVE', style: TextStyle(color: Color(0xFF6D28D9), fontSize: 10, fontWeight: FontWeight.w900)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Info Rows
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            child: Column(
                              children: details.map((d) => _BankInfoRow(label: d.label, value: d.value)).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 48),

                    // trust badge
                    Opacity(
                      opacity: 0.3,
                      child: Column(
                        children: [
                          Icon(LucideIcons.checkCircle2, size: 32, color: isDark ? Colors.white : Colors.grey),
                          const SizedBox(height: 8),
                          const Text('VERIFIED MERCHANT ACCOUNT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 4.0)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BankInfoRow extends StatefulWidget {
  final String label;
  final String value;
  const _BankInfoRow({required this.label, required this.value});

  @override
  State<_BankInfoRow> createState() => _BankInfoRowState();
}

class _BankInfoRowState extends State<_BankInfoRow> {
  bool _copied = false;

  void _handleCopy() {
    Clipboard.setData(ClipboardData(text: widget.value));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${widget.label} copied!'), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: _handleCopy,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: isDark ? Colors.white10 : Colors.grey[100]!))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.5)),
                const SizedBox(height: 4),
                Text(widget.value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
              ],
            ),
            _copied
                ? const Icon(LucideIcons.check, color: Colors.green, size: 18)
                : Icon(LucideIcons.copy, color: isDark ? Colors.white24 : Colors.grey[300], size: 16),
          ],
        ),
      ),
    );
  }
}


// ---------------- LIVE TRACKING SCREEN ----------------

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Live Tracking',
          style: GoogleFonts.montserrat(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF7B61FF).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Current Status', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                        child: const Text('ON TIME', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(LucideIcons.truck, color: Colors.white, size: 40),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('TN-37-BY-8822', style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                          const Text('Mahindra Bolero • 1.5 Ton', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text('DELIVERY TIMELINE', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5, color: Colors.grey)),
            const SizedBox(height: 24),
            _buildTrackingStep('Vehicle Loaded', 'Completed at 08:30 AM', true, true, isDark),
            _buildTrackingStep('In-Transit', 'Left Warehouse at 09:15 AM', true, true, isDark),
            _buildTrackingStep('Out for Delivery', 'Expected by 11:30 AM', true, false, isDark, isCurrent: true),
            _buildTrackingStep('Arrived at Hub', 'Scheduled for 01:00 PM', false, false, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingStep(String title, String subtitle, bool isDone, bool showAfterline, bool isDark, {bool isCurrent = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isDone ? const Color(0xFF7B61FF) : (isDark ? const Color(0xFF1A1E3D) : Colors.grey[200]),
                shape: BoxShape.circle,
                border: isCurrent ? Border.all(color: const Color(0xFFFF7EB3), width: 3) : null,
              ),
              child: Icon(
                isDone ? LucideIcons.check : LucideIcons.circle,
                size: 16,
                color: isDone ? Colors.white : Colors.grey,
              ),
            ),
            if (showAfterline)
              Container(
                width: 2,
                height: 50,
                color: isDone ? const Color(0xFF7B61FF) : Colors.grey[300],
              ),
          ],
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isCurrent ? const Color(0xFF7B61FF) : (isDark ? Colors.white : Colors.black),
                ),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------- STOCK REPORT SCREEN ----------------

class StockReportScreen extends StatelessWidget {
  const StockReportScreen({super.key});

  final List<StockItem> stocks = const [
    StockItem(name: 'IDHAYAM SESAME OIL - 1L', stock: '120 CASES', status: 'In Stock'),
    StockItem(name: 'MANTRA GROUNDNUT OIL - 500ML', stock: '85 CASES', status: 'In Stock'),
    StockItem(name: 'IDHAYAM DOT OIL - 200ML', stock: '12 CASES', status: 'Low Stock'),
    StockItem(name: 'SESAME OIL POUCH - 100ML', stock: '240 CASES', status: 'In Stock'),
    StockItem(name: 'CASTOR OIL - 50ML', stock: '45 CASES', status: 'In Stock'),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Stock Report', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: stocks.length,
        itemBuilder: (context, index) {
          final item = stocks[index];
          final isLow = item.status == 'Low Stock';
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(item.status, style: TextStyle(color: isLow ? Colors.red : Colors.green, fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                Text(item.stock, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF7B61FF))),
              ],
            ),
          );
        },
      ),
    );
  }
}

class StockItem {
  final String name;
  final String stock;
  final String status;
  const StockItem({required this.name, required this.stock, required this.status});
}

// ---------------- ORDER DETAILS SCREEN ----------------

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  final List<OrderHistoryItem> orders = const [
    OrderHistoryItem(id: 'ORD-9981', date: '28 MAR 2026', amount: '₹ 12,450', status: 'Delivered', color: Colors.green),
    OrderHistoryItem(id: 'ORD-8742', date: '25 MAR 2026', amount: '₹ 8,900', status: 'Invoiced', color: Colors.blue),
    OrderHistoryItem(id: 'ORD-7712', date: '20 MAR 2026', amount: '₹ 15,600', status: 'Pending', color: Colors.orange),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Order History', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: order.color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                      child: Text(order.status, style: TextStyle(color: order.color, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ],
                ),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order.date, style: const TextStyle(color: Colors.grey)),
                    Text(order.amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF7B61FF))),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class OrderHistoryItem {
  final String id;
  final String date;
  final String amount;
  final String status;
  final Color color;
  const OrderHistoryItem({required this.id, required this.date, required this.amount, required this.status, required this.color});
}

// ---------------- SALES INVOICE SCREEN ----------------

class SalesInvoiceScreen extends StatelessWidget {
  const SalesInvoiceScreen({super.key});

  final List<InvoiceItemData> invoices = const [
    InvoiceItemData(id: 'INV-2024-001', date: '28 MAR 2026', amount: '₹ 25,600', status: 'PAID', color: Colors.green),
    InvoiceItemData(id: 'INV-2024-002', date: '24 MAR 2026', amount: '₹ 18,900', status: 'PAID', color: Colors.green),
    InvoiceItemData(id: 'INV-2024-003', date: '20 MAR 2026', amount: '₹ 45,000', status: 'DUE', color: Colors.red),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Sales Invoices', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: invoices.length,
        itemBuilder: (context, index) {
          final inv = invoices[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => InvoiceDetailsScreen(invoice: inv)));
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(inv.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(inv.date, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(inv.amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF7B61FF))),
                      const SizedBox(height: 4),
                      Text(inv.status, style: TextStyle(color: inv.color, fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class InvoiceItemData {
  final String id;
  final String date;
  final String amount;
  final String status;
  final Color color;
  const InvoiceItemData({required this.id, required this.date, required this.amount, required this.status, required this.color});
}

// ---------------- INVOICE DETAILS SCREEN ----------------

class InvoiceDetailsScreen extends StatelessWidget {
  final InvoiceItemData invoice;
  const InvoiceDetailsScreen({super.key, required this.invoice});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: const Text('Invoice Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)]),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Column(
                children: [
                  const Text('Invoice Total', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text(invoice.amount, style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSmallInfo('INVOICE ID', invoice.id),
                      _buildSmallInfo('STATUS', invoice.status),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Items Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('3 items', style: TextStyle(color: Colors.grey[600])),
              ],
            ),
            const SizedBox(height: 20),
            _buildProductRow('IDHAYAM SESAME OIL - 1L', '15 Cases', '₹ 15,000', isDark),
            _buildProductRow('MANTRA GROUNDNUT OIL - 500ML', '10 Cases', '₹ 8,000', isDark),
            _buildProductRow('CASTOR OIL - 50ML', '5 Cases', '₹ 2,600', isDark),
            const Divider(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Net Amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(invoice.amount, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF7B61FF))),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(LucideIcons.download),
              label: const Text('Download PDF Invoice'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
                backgroundColor: const Color(0xFF7B61FF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallInfo(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }

  Widget _buildProductRow(String name, String qty, String price, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(qty, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ---------------- CUSTOMERS SCREEN ----------------

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  final List<CustomerItem> customers = const [
    CustomerItem(name: 'ANNAMALAIRAJ G S', shop: 'Sri Vari Stores', place: 'Pollachi', balance: '₹ 2,450'),
    CustomerItem(name: 'BALASUBRAMANIAM R', shop: 'RBS Supermarket', place: 'Udumalpet', balance: '₹ 15,000'),
    CustomerItem(name: 'MANICKAVASAGAM S', shop: 'Mani Grocery', place: 'Tirupur', balance: '₹ 0'),
    CustomerItem(name: 'RAMAKRISHNAN K', shop: 'RK Provision Stores', place: 'Coimbatore', balance: '₹ 45,700'),
    CustomerItem(name: 'SENTHIL KUMAR P', shop: 'SK Mart', place: 'Erode', balance: '₹ 8,900'),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Customers', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: customers.length,
        itemBuilder: (context, index) {
          final cust = customers[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(color: const Color(0xFF7B61FF).withOpacity(0.1), shape: BoxShape.circle),
                  child: Center(
                    child: Text(cust.name[0], style: const TextStyle(color: Color(0xFF7B61FF), fontWeight: FontWeight.bold, fontSize: 20)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(cust.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('${cust.shop} • ${cust.place}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('OUTSTANDING', style: TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.bold)),
                    Text(cust.balance, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CustomerItem {
  final String name;
  final String shop;
  final String place;
  final String balance;
  const CustomerItem({required this.name, required this.shop, required this.place, required this.balance});
}

// ---------------- CONTACT US SCREEN ----------------

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Contact Support', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF7B61FF), Color(0xFFFF7EB3)]),
                borderRadius: BorderRadius.circular(35),
              ),
              child: Column(
                children: [
                  const Icon(LucideIcons.helpCircle, color: Colors.white, size: 48),
                  const SizedBox(height: 16),
                  const Text('How can we help?', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Support is available 10AM - 6PM', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildContactOption(LucideIcons.phone, 'Call Coordinator', '+91 94426 00000', Colors.blue, isDark),
            _buildContactOption(LucideIcons.messageSquare, 'WhatsApp Support', '+91 90000 12345', Colors.green, isDark),
            _buildContactOption(LucideIcons.mail, 'Official Email', 'support@idhayam.com', Colors.orange, isDark),
            _buildContactOption(LucideIcons.mapPin, 'Corporate Office', 'Coimbatore HQ', Colors.purple, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildContactOption(IconData icon, String title, String value, Color color, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------- SEARCH SCREEN ----------------

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: const InputDecoration(
            hintText: 'Search products, orders, customers...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey),
          ),
        ),
        backgroundColor: isDark ? const Color(0xFF13162F) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(LucideIcons.arrowLeft, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(LucideIcons.search, size: 60, color: Colors.grey.withOpacity(0.3)),
            const SizedBox(height: 16),
            const Text('Search for anything here', style: TextStyle(color: Colors.grey, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// ---------------- NOTIFICATION SCREEN ----------------

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<NotifyItem> notifications = const [
    NotifyItem(
      title: 'New Price List Released',
      desc: 'Check the latest price update for April 2026',
      time: 'Just now',
      color: Colors.blue,
      icon: LucideIcons.tag,
    ),
    NotifyItem(
      title: 'Order Dispatched',
      desc: 'Vehicle TN-37-BY-8822 has left the warehouse',
      time: '2 hours ago',
      color: Colors.green,
      icon: LucideIcons.truck,
    ),
    NotifyItem(
      title: 'Payment Received',
      desc: '₹ 12,450 successfully updated in your ledger',
      time: '1 day ago',
      color: Colors.orange,
      icon: LucideIcons.checkCircle,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1129) : const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: Text('Notifications', style: GoogleFonts.montserrat(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: isDark ? Colors.white : Colors.black,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final note = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A1E3D) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: note.color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
                  child: Icon(note.icon, color: note.color, size: 24),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text(note.desc, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      const SizedBox(height: 4),
                      Text(note.time, style: TextStyle(color: isDark ? Colors.white30 : Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class NotifyItem {
  final String title;
  final String desc;
  final String time;
  final Color color;
  final IconData icon;
  const NotifyItem({required this.title, required this.desc, required this.time, required this.color, required this.icon});
}
