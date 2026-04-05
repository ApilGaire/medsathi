import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isLogin = true;

  Future<void> _authenticate() async {
    setState(() => _isLoading = true);
    try {
      if (_isLogin) {
        await Supabase.instance.client.auth.signInWithPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      } else {
        await Supabase.instance.client.auth.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Auth Error: ${e.message}')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Unexpected error occurred.')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    try {
      await Supabase.instance.client.auth.signInWithOAuth(OAuthProvider.google);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to sign in with Google')));
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            return Row(
              children: [
                Expanded(flex: 5, child: _buildBrandSide()),
                Expanded(flex: 7, child: _buildFormSide(context)),
              ],
            );
          } else {
            return _buildFormSide(context, isMobile: true);
          }
        },
      ),
    );
  }

  Widget _buildBrandSide() {
    return Container(
      color: AppTheme.primary,
      padding: const EdgeInsets.all(48),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuC81_EC1MOkcTlsr771AkdpPXLzkq9QtVSJn2TS9c7aNg4WSouA6WX_f5PbRoSQ7BmF1RYsL2ckTFmzhSSeQfl6WWT2AEkAy4JQ7Wx9O5V5CB4bgiI3zEr7jOWlWkjK-VdY5f8ujJGxygaCOcwl5_jOh1fd3y3F0mLGKuuSD1F6UNzqKDV3Gm5HyGspkP2WyI6Na7ZegRlZrclM264rIvBdvD1tsNdwa9ohgcnSYeVOvgyy-K6eMhKOito5QYSFLhYASeqoYxc5PA'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.medical_services, color: AppTheme.onPrimary, size: 36),
                  SizedBox(width: 12),
                  Text('Medsathi', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.onPrimary, letterSpacing: -1)),
                ],
              ),
              const SizedBox(height: 32),
              const Text('Empowering Clinical Precision.',
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppTheme.onPrimary, height: 1.1)),
              const SizedBox(height: 24),
              const Text('A dedicated platform for healthcare professionals designed with the "Empathetic Architect" philosophy. Structured data, intuitive workflows.',
                  style: TextStyle(fontSize: 18, color: AppTheme.onPrimaryContainer, fontWeight: FontWeight.w500, height: 1.5)),
              const SizedBox(height: 48),
              Row(
                children: [
                  _statBox('99.9%', 'System Uptime'),
                  const SizedBox(width: 16),
                  _statBox('256-bit', 'Data Security'),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: AppTheme.onPrimary)),
          Text(label, style: const TextStyle(fontSize: 14, color: AppTheme.onPrimaryContainer)),
        ],
      ),
    );
  }

  Widget _buildFormSide(BuildContext context, {bool isMobile = false}) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 48, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isMobile) ...[
                Row(
                  children: const [
                    Icon(Icons.medical_services, color: AppTheme.primary, size: 32),
                    SizedBox(width: 8),
                    Text('Medsathi', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.primary, letterSpacing: -1)),
                  ],
                ),
                const SizedBox(height: 40),
              ],
              Text(_isLogin ? 'Welcome back' : 'Create Account', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.onSurface, letterSpacing: -0.5)),
              const SizedBox(height: 8),
              Text(_isLogin ? 'Access your clinical dashboard to manage patient care.' : 'Register to access the clinical dashboard.', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppTheme.onSurfaceVariant)),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: AppTheme.outlineVariant.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(color: AppTheme.primary.withOpacity(0.05), blurRadius: 32, offset: const Offset(0, 12))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: Text('Email Address', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.onSurfaceVariant)),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'doctor@medsathi.com',
                          hintStyle: TextStyle(color: AppTheme.outlineVariant, fontWeight: FontWeight.w500),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 4),
                          child: Text('Password', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.onSurfaceVariant)),
                        ),
                        if (_isLogin)
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                            child: const Text('Forgot Password?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          hintText: '••••••••',
                          hintStyle: TextStyle(color: AppTheme.outlineVariant, fontWeight: FontWeight.w500),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _authenticate,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: AppTheme.onPrimary,
                        minimumSize: const Size.fromHeight(56),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                        elevation: 4,
                        shadowColor: AppTheme.primary.withOpacity(0.5),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: _isLoading 
                        ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text(_isLogin ? 'Sign In' : 'Sign Up', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                           const SizedBox(width: 8),
                           Icon(_isLogin ? Icons.login : Icons.person_add, size: 20),
                         ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      children: [
                        const Expanded(child: Divider(color: AppTheme.surfaceContainerHighest)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          color: Colors.white,
                          child: const Text('Or continue with', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.onSurfaceVariant)),
                        ),
                        const Expanded(child: Divider(color: AppTheme.surfaceContainerHighest)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _signInWithGoogle,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              side: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.5)),
                              backgroundColor: AppTheme.surfaceContainerLow,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.network('https://lh3.googleusercontent.com/aida-public/AB6AXuA1IupY2PUOotJRx4sJ4A-mhFs8Jhi0bJ9z2R0gVMHTfygIK8iHbFYA7Kxv3pJWd5bi17DD6r1EbqMqO1wjO8RnP3D3W--pHm-clxd5-9p1DoLOgg1iLDWxWVYIzezkVU-JIAFN2OvmvynSKO3OEz0NTJnCs7qNBkLfvjqGSbVvcXwQ1_GYi6u8krhxVFDGki1tPFrcJm-W7IQXW_bD6PJLcWgQwAZF_7y0iqk0B-EIxTSK-xr0Ab6ESFxlRawOEgbCcauJnYsC4w', width: 20, height: 20),
                                const SizedBox(width: 8),
                                const Text('Google', style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.onSurface, fontSize: 15)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              side: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.5)),
                              backgroundColor: AppTheme.surfaceContainerLow,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(Icons.apple, color: Colors.black, size: 22),
                                SizedBox(width: 8),
                                Text('Apple', style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.onSurface, fontSize: 15)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Text(_isLogin ? "Don't have an account?" : "Already have an account?", style: const TextStyle(color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.w500)),
                     const SizedBox(width: 4),
                     TextButton(
                       onPressed: () {
                         setState(() {
                           _isLogin = !_isLogin;
                         });
                       },
                       style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                       child: Text(_isLogin ? 'Create an Account' : 'Sign In', style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
                     )
                  ],
                ),
              ),
              const SizedBox(height: 48),
              Container(
                padding: const EdgeInsets.only(top: 32),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: AppTheme.outlineVariant.withOpacity(0.3))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('© 2024 Medsathi Inc.', style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceVariant, fontWeight: FontWeight.w500)),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                          child: const Text('Help Center', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
                        ),
                        const SizedBox(width: 16),
                        TextButton(
                           onPressed: () {},
                           style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                           child: const Text('Privacy', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.onSurfaceVariant)),
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
