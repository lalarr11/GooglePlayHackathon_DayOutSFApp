// login_popup.dart
import 'package:flutter/material.dart';
import 'package:dayout/app_theme.dart';
import 'package:dayout/db_service.dart';

enum _AuthStep { 
  choice, 
  login, 
  register, 
  profileActivity,     // Part 1: Select all that apply
  profileSpend,        // Part 2: Spending slider
  profileTransit,      // Part 3: Transit mode
  profileSocial        // Part 4: Introvert/Extrovert slider
}

/// Blocking, non-dismissible popup shown once when the app launches.
/// Walks the user through choosing Login or Register, checking/creating
/// their credentials against the database, and (for new accounts) a 
/// 4-step sequential preference questionnaire before letting them into the app.
class LoginPopup extends StatefulWidget {
  const LoginPopup({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const LoginPopup(),
    );
  }

  @override
  State<LoginPopup> createState() => _LoginPopupState();
}

class _LoginPopupState extends State<LoginPopup> {
  _AuthStep _step = _AuthStep.choice;

  final _loginUsernameController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _registerUsernameController = TextEditingController();
  final _registerPasswordController = TextEditingController();

  bool _isSubmitting = false;
  String? _errorText;

  // Profile Form State
  // Part 1: Select all that apply options
  final Map<String, bool> _selectedActivities = {
    'A Hike': false,
    'A Museum': false,
    'Coffee Shop': false,
    'Park Picnic': false,
    'Art Gallery': false,
    'Gym / Fitness': false,
  };

  // Part 2: Spending slider ($0 to $100+, increments of $20)
  double _spendValue = 40.0;

  // Part 3: Main mode of transit
  String _transitMode = 'Transit';
  final List<String> _transitOptions = ['Walking', 'Transit', 'Car'];

  // Part 4: Introverted to Extroverted slider
  double _socialValue = 50.0;

  @override
  void dispose() {
    _loginUsernameController.dispose();
    _loginPasswordController.dispose();
    _registerUsernameController.dispose();
    _registerPasswordController.dispose();
    super.dispose();
  }

  void _resetToChoice() {
    setState(() {
      _step = _AuthStep.choice;
      _loginUsernameController.clear();
      _loginPasswordController.clear();
    });
  }

  Future<void> _handleLoginSubmit() async {
    final username = _loginUsernameController.text.trim();
    final password = _loginPasswordController.text;

    if (username.isEmpty || password.isEmpty) {
      setState(() => _errorText = 'Enter a username and password.');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });

    try {
      final isValid = await DbService.instance.checkLogin(username, password);
      if (!mounted) return;

      if (isValid) {
        Navigator.of(context).pop();
      } else {
        setState(() {
          _isSubmitting = false;
          _errorText = 'Incorrect username or password.';
        });
        _resetToChoice();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorText = 'Could not reach the database. Try again.';
      });
    }
  }

  Future<void> _handleRegisterSubmit() async {
    final username = _registerUsernameController.text.trim();
    final password = _registerPasswordController.text;

    if (username.isEmpty || password.isEmpty) {
      setState(() => _errorText = 'Enter a username and password.');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });

    try {
      final created =
          await DbService.instance.registerUser(username, password);
      if (!mounted) return;

      if (created) {
        // Move to Step 1 of the sequential profile form flow
        setState(() {
          _isSubmitting = false;
          _errorText = null;
          _step = _AuthStep.profileActivity;
        });
      } else {
        setState(() {
          _isSubmitting = false;
          _errorText = 'That username is already taken.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorText = 'Could not reach the database. Try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isProfileStep = _step == _AuthStep.profileActivity ||
        _step == _AuthStep.profileSpend ||
        _step == _AuthStep.profileTransit ||
        _step == _AuthStep.profileSocial;

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Container(
          width: screenSize.width * 0.85,
          height: screenSize.height * 0.54, // 10% smaller than 0.60
          constraints: BoxConstraints(
            maxWidth: isProfileStep ? 500 : 440,
            maxHeight: screenSize.height * 0.61, // 10% smaller than 0.68
            minHeight: 346, // 10% smaller than 384
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(28, 16, 28, 20),
                  child: _buildBody(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    String title = 'Welcome to DayOut';
    String subtitle = 'Log in or create an account to continue';

    if (_step == _AuthStep.profileActivity ||
        _step == _AuthStep.profileSpend ||
        _step == _AuthStep.profileTransit ||
        _step == _AuthStep.profileSocial) {
      title = 'Tell Us About Your Vibe';
      subtitle = 'Step ${_getStepNumber()} of 4: Customize your preferences';
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 18, 28, 16),
      decoration: const BoxDecoration(gradient: AppColors.appBarGradient),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Container(
                height: 20,
                decoration: const BoxDecoration(
                  gradient: AppColors.glossHighlight,
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }

  int _getStepNumber() {
    switch (_step) {
      case _AuthStep.profileActivity:
        return 1;
      case _AuthStep.profileSpend:
        return 2;
      case _AuthStep.profileTransit:
        return 3;
      case _AuthStep.profileSocial:
        return 4;
      default:
        return 1;
    }
  }

  Widget _buildBody() {
    switch (_step) {
      case _AuthStep.choice:
        return _buildChoiceStep();
      case _AuthStep.login:
        return _buildLoginStep();
      case _AuthStep.register:
        return _buildRegisterStep();
      case _AuthStep.profileActivity:
        return _buildProfileActivityStep();
      case _AuthStep.profileSpend:
        return _buildProfileSpendStep();
      case _AuthStep.profileTransit:
        return _buildProfileTransitStep();
      case _AuthStep.profileSocial:
        return _buildProfileSocialStep();
    }
  }

  Widget _buildChoiceStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Let\'s get started!',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
          textAlign: TextAlign.center,
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _PrimaryAuthButton(
              label: 'Log in',
              icon: Icons.login,
              onPressed: () => setState(() {
                _errorText = null;
                _step = _AuthStep.login;
              }),
            ),
            const SizedBox(height: 12),
            _SecondaryAuthButton(
              label: 'Create an account',
              icon: Icons.person_add_alt,
              onPressed: () => setState(() {
                _errorText = null;
                _step = _AuthStep.register;
              }),
            ),
          ],
        ),
        Center(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'Skip for testing',
              style: TextStyle(color: AppColors.inkSoft, fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _AuthTextField(
              controller: _loginUsernameController,
              label: 'Username',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _AuthTextField(
              controller: _loginPasswordController,
              label: 'Password',
              icon: Icons.lock_outline,
              obscureText: true,
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorText!,
                style: const TextStyle(color: AppColors.redDark, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _PrimaryAuthButton(
              label: _isSubmitting ? 'Logging in...' : 'Log in',
              icon: Icons.login,
              onPressed: _isSubmitting ? null : _handleLoginSubmit,
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: _isSubmitting ? null : _resetToChoice,
                child: const Text('Back to options', style: TextStyle(color: AppColors.blue)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRegisterStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _AuthTextField(
              controller: _registerUsernameController,
              label: 'Choose a username',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 12),
            _AuthTextField(
              controller: _registerPasswordController,
              label: 'Choose a password',
              icon: Icons.lock_outline,
              obscureText: true,
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorText!,
                style: const TextStyle(color: AppColors.redDark, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _PrimaryAuthButton(
              label: _isSubmitting ? 'Creating account...' : 'Create account',
              icon: Icons.person_add_alt,
              onPressed: _isSubmitting ? null : _handleRegisterSubmit,
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: _isSubmitting ? null : _resetToChoice,
                child: const Text('Back to options', style: TextStyle(color: AppColors.blue)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Part 1: Select all that apply activities
  Widget _buildProfileActivityStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'What are your typical hangout activities? (Select all that apply)',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.ink,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _selectedActivities.keys.map((activity) {
            return SizedBox(
              height: 34,
              child: CheckboxListTile(
                title: Text(activity, style: const TextStyle(fontSize: 13)),
                value: _selectedActivities[activity],
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                dense: true,
                visualDensity: VisualDensity.compact,
                onChanged: (bool? val) {
                  setState(() {
                    _selectedActivities[activity] = val ?? false;
                  });
                },
              ),
            );
          }).toList(),
        ),
        _PrimaryAuthButton(
          label: 'Next',
          icon: Icons.arrow_forward,
          onPressed: () {
            setState(() {
              _step = _AuthStep.profileSpend;
            });
          },
        ),
      ],
    );
  }

  // Part 2: Spending Slider ($0 to $100+, increments of $20)
  Widget _buildProfileSpendStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'On average, how much do you usually spend on a hangout?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.ink,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _spendValue >= 100 ? '\$100+' : '\$${_spendValue.toInt()}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.blue,
                fontSize: 28,
              ),
            ),
            const SizedBox(height: 8),
            Slider(
              value: _spendValue,
              min: 0,
              max: 100,
              divisions: 5,
              label: _spendValue >= 100 ? '\$100+' : '\$${_spendValue.toInt()}',
              onChanged: (val) {
                setState(() => _spendValue = val);
              },
            ),
          ],
        ),
        _PrimaryAuthButton(
          label: 'Next',
          icon: Icons.arrow_forward,
          onPressed: () {
            setState(() {
              _step = _AuthStep.profileTransit;
            });
          },
        ),
      ],
    );
  }

  // Part 3: Main Mode of Transit
  Widget _buildProfileTransitStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'What is your main mode of transit during a hangout?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.ink,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _transitOptions.map((mode) {
            final isSelected = _transitMode == mode;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: isSelected ? AppColors.blueTint : AppColors.white,
                  side: BorderSide(
                    color: isSelected ? AppColors.blue : AppColors.divider,
                    width: isSelected ? 2 : 1,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  setState(() => _transitMode = mode);
                },
                child: Text(
                  mode,
                  style: TextStyle(
                    color: isSelected ? AppColors.blueDark : AppColors.ink,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        _PrimaryAuthButton(
          label: 'Next',
          icon: Icons.arrow_forward,
          onPressed: () {
            setState(() {
              _step = _AuthStep.profileSocial;
            });
          },
        ),
      ],
    );
  }

  // Part 4: Introverted to Extroverted Slider
  Widget _buildProfileSocialStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Where do you fall on the introverted to extroverted spectrum?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.ink,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Introverted', style: TextStyle(fontSize: 13, color: AppColors.inkSoft, fontWeight: FontWeight.w600)),
                Text('Extroverted', style: TextStyle(fontSize: 13, color: AppColors.inkSoft, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 6),
            Slider(
              value: _socialValue,
              min: 0,
              max: 100,
              onChanged: (val) {
                setState(() => _socialValue = val);
              },
            ),
          ],
        ),
        _PrimaryAuthButton(
          label: 'Finish & Start Exploring',
          icon: Icons.check,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

/// Rounded, tinted text field shared by the login and register forms.
class _AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool obscureText;

  const _AuthTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.blue, size: 20),
        filled: true,
        fillColor: AppColors.blueTint,
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
      ),
    );
  }
}

/// Solid red gradient button — the primary action on each step.
class _PrimaryAuthButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const _PrimaryAuthButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: disabled
                ? const LinearGradient(
                    colors: [AppColors.divider, AppColors.divider],
                  )
                : AppColors.primaryButtonGradient,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Outlined blue button — the secondary action on the choice screen.
class _SecondaryAuthButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _SecondaryAuthButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.blueTint,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.blue, width: 1.4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.blueDark, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.blueDark,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}