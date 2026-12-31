import 'package:material_ui/material_ui.dart';

enum UserRole { petOwner, veterinarian }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _extraController = TextEditingController();

  UserRole _role = UserRole.petOwner;
  bool _isSignUp = false;
  bool _obscurePassword = true;
  bool _isLoggedIn = false;
  String _signedInEmail = '';
  String _signedInExtra = '';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _extraController.dispose();
    super.dispose();
  }

  String get _roleLabel =>
      _role == UserRole.petOwner ? 'Pet Owner' : 'Veterinarian';

  IconData get _roleIcon =>
      _role == UserRole.petOwner ? Icons.pets : Icons.medical_services_outlined;

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _signedInEmail = _emailController.text.trim();
      _signedInExtra = _extraController.text.trim();
      _isLoggedIn = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isSignUp
              ? '$_roleLabel account created for $_signedInEmail.'
              : 'Welcome back, $_roleLabel ($_signedInEmail)!',
        ),
      ),
    );
  }

  void _logout() {
    setState(() {
      _isLoggedIn = false;
      _signedInEmail = '';
      _signedInExtra = '';
      _passwordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (_isLoggedIn) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(
                        _roleIcon,
                        size: 34,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Chip(
                      avatar: Icon(_roleIcon, size: 16),
                      label: Text(_roleLabel),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Signed In',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _signedInEmail,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (_signedInExtra.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        _role == UserRole.petOwner
                            ? 'Pet: $_signedInExtra'
                            : 'License ID: $_signedInExtra',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton.tonalIcon(
                      onPressed: _logout,
                      icon: const Icon(Icons.logout),
                      label: const Text('Log Out'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 8),
          CircleAvatar(
            radius: 30,
            backgroundColor: colors.primaryContainer,
            child: Icon(_roleIcon, size: 30, color: colors.onPrimaryContainer),
          ),
          const SizedBox(height: 14),
          Text(
            _isSignUp ? 'Create $_roleLabel Account' : '$_roleLabel Login',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _role == UserRole.petOwner
                ? 'Access consultations and manage your pet’s care.'
                : 'Manage appointments and support pet parents online.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          SegmentedButton<UserRole>(
            segments: const [
              ButtonSegment<UserRole>(
                value: UserRole.petOwner,
                label: Text('Pet Owner'),
                icon: Icon(Icons.pets),
              ),
              ButtonSegment<UserRole>(
                value: UserRole.veterinarian,
                label: Text('Veterinarian'),
                icon: Icon(Icons.medical_services_outlined),
              ),
            ],
            selected: {_role},
            onSelectionChanged: (selection) {
              setState(() {
                _role = selection.first;
                _extraController.clear();
              });
            },
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty || !text.contains('@')) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if ((value ?? '').length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    if (_isSignUp) ...[
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _extraController,
                        decoration: InputDecoration(
                          labelText: _role == UserRole.petOwner
                              ? 'Pet Name (optional)'
                              : 'Vet License Number',
                          prefixIcon: Icon(
                            _role == UserRole.petOwner
                                ? Icons.pets_outlined
                                : Icons.badge_outlined,
                          ),
                        ),
                        validator: (value) {
                          if (_role == UserRole.veterinarian &&
                              (value?.trim().isEmpty ?? true)) {
                            return 'License number is required for veterinarians';
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _submit,
                        child: Text(
                          _isSignUp
                              ? 'Sign Up as $_roleLabel'
                              : 'Login as $_roleLabel',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => setState(() => _isSignUp = !_isSignUp),
            child: Text(
              _isSignUp
                  ? 'Already have an account? Login'
                  : 'New $_roleLabel? Create an account',
            ),
          ),
        ],
      ),
    );
  }
}
