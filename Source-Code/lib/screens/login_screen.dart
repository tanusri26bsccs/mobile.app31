import 'package:material_ui/material_ui.dart';

import '../services/auth_service.dart';
import 'owner_dashboard_screen.dart';
import 'register_screen.dart';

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
  final _authService = AuthService();

  UserRole _role = UserRole.petOwner;
  bool _obscurePassword = true;
  bool _isSubmitting = false;
  AuthUser? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final user = await _authService.getCurrentUser();
    if (!mounted) return;
    setState(() => _currentUser = user);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String get _roleLabel =>
      _role == UserRole.petOwner ? 'Pet Owner' : 'Veterinarian';

  IconData get _roleIcon =>
      _role == UserRole.petOwner ? Icons.pets : Icons.medical_services_outlined;

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);

    final user = await _authService.login(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid email or password. Please register first.'),
        ),
      );
      return;
    }

    setState(() => _currentUser = user);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Welcome back, ${user.name}!')),
    );
  }

  Future<void> _openRegister() async {
    final registered = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => RegisterScreen(initialRole: _roleLabel),
      ),
    );
    if (registered == true) {
      await _loadSession();
    }
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    setState(() {
      _currentUser = null;
      _passwordController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final user = _currentUser;

    if (user != null) {
      final isVet = user.role == 'Veterinarian';
      if (!isVet) {
        return OwnerDashboardScreen(user: user, onLogout: _logout);
      }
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
                        isVet ? Icons.medical_services_outlined : Icons.pets,
                        size: 34,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Chip(
                      avatar: Icon(
                        isVet ? Icons.medical_services_outlined : Icons.pets,
                        size: 16,
                      ),
                      label: Text(user.role),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      user.name,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      user.email,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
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
            '$_roleLabel Login',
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
            onSelectionChanged: (selection) =>
                setState(() => _role = selection.first),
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
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _isSubmitting ? null : _submit,
                        child: Text(
                          _isSubmitting ? 'Signing In...' : 'Login as $_roleLabel',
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
            onPressed: _openRegister,
            child: const Text('New to PawCare? Create an account'),
          ),
        ],
      ),
    );
  }
}
