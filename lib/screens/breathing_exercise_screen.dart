import 'package:flutter/material.dart';
import 'dart:async';
import '../constants/colors.dart';

class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});

  @override
  State<BreathingExerciseScreen> createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  Timer? _timer;
  
  bool _isActive = false;
  int _currentPhase = 0; // 0: Inhale, 1: Hold, 2: Exhale, 3: Hold
  int _cycleCount = 0;
  int _totalCycles = 8;
  
  final List<String> _phaseTexts = ['Breathe In', 'Hold', 'Breathe Out', 'Hold'];
  final List<int> _phaseDurations = [4, 7, 8, 1]; // 4-7-8 breathing technique
  final List<Color> _phaseColors = [
    AppColors.pastelBlue,
    AppColors.lavender,
    AppColors.softPink,
    AppColors.success,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  void _startExercise() {
    setState(() {
      _isActive = true;
      _currentPhase = 0;
      _cycleCount = 0;
    });
    _runPhase();
  }

  void _stopExercise() {
    setState(() {
      _isActive = false;
    });
    _timer?.cancel();
    _animationController.reset();
  }

  void _runPhase() {
    if (!_isActive || !mounted) return;
    
    final duration = _phaseDurations[_currentPhase];
    
    // Update animation based on phase
    if (_currentPhase == 0) { // Inhale
      _animationController.duration = Duration(seconds: duration);
      _animationController.forward();
    } else if (_currentPhase == 2) { // Exhale
      _animationController.duration = Duration(seconds: duration);
      _animationController.reverse();
    }
    
    _timer = Timer(Duration(seconds: duration), () {
      if (!_isActive || !mounted) return;
      
      setState(() {
        _currentPhase = (_currentPhase + 1) % 4;
        if (_currentPhase == 0) {
          _cycleCount++;
        }
      });
      
      if (_cycleCount >= _totalCycles) {
        _completeExercise();
      } else {
        _runPhase();
      }
    });
  }

  void _completeExercise() {
    setState(() {
      _isActive = false;
    });
    _animationController.reset();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exercise Complete! 🎉'),
        content: const Text('Great job! You\'ve completed your breathing exercise. How do you feel?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('4-7-8 Breathing'),
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          children: [
            // Instructions Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'How it works:',
                      style: AppTextStyles.heading3.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      '• Breathe in for 4 seconds\n• Hold for 7 seconds\n• Breathe out for 8 seconds\n• Brief pause and repeat',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Progress
            if (_isActive) ...[
              Text(
                'Cycle ${_cycleCount + 1} of $_totalCycles',
                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
            
            // Breathing Circle
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _scaleAnimation,
                      builder: (context, child) {
                        return Container(
                          width: 200 * _scaleAnimation.value,
                          height: 200 * _scaleAnimation.value,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                _phaseColors[_currentPhase].withOpacity(0.3),
                                _phaseColors[_currentPhase].withOpacity(0.1),
                              ],
                            ),
                            border: Border.all(
                              color: _phaseColors[_currentPhase],
                              width: 3,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.air,
                              size: 60,
                              color: _phaseColors[_currentPhase],
                            ),
                          ),
                        );
                      },
                    ),
                    
                    const SizedBox(height: AppSpacing.xl),
                    
                    if (_isActive) ...[
                      Text(
                        _phaseTexts[_currentPhase],
                        style: AppTextStyles.heading2.copyWith(
                          color: _phaseColors[_currentPhase],
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        '${_phaseDurations[_currentPhase]} seconds',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ] else ...[
                      Text(
                        'Ready to begin?',
                        style: AppTextStyles.heading2.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Find a comfortable position and tap start',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (!_isActive) ...[
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _startExercise,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.pastelBlue,
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                      ),
                      child: const Text('Start Exercise'),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _stopExercise,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.error),
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                      ),
                      child: Text(
                        'Stop',
                        style: AppTextStyles.body.copyWith(color: AppColors.error),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }
}