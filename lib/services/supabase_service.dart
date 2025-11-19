import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseClient client = Supabase.instance.client;
  
  static User? get currentUser => client.auth.currentUser;
  static String? get userId => currentUser?.id;
  
  static Future<AuthResponse> signUp(String email, String password) async {
    return await client.auth.signUp(
      email: email,
      password: password,
      emailRedirectTo: 'pocketfinance://auth',
    );
  }
  
  static Future<AuthResponse> signIn(String email, String password) async {
    return await client.auth.signInWithPassword(email: email, password: password);
  }
  
  static Future<void> resendConfirmationEmail(String email) async {
    await client.auth.resend(
      type: OtpType.signup,
      email: email,
      emailRedirectTo: 'pocketfinance://auth',
    );
  }
  
  static Future<void> signOut() async {
    await client.auth.signOut();
  }
  
  static Stream<AuthState> get authStateChanges => client.auth.onAuthStateChange;
}
