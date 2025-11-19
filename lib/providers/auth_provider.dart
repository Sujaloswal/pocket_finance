import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase_service.dart';

final authStateProvider = StreamProvider<AuthState>((ref) {
  return SupabaseService.authStateChanges;
});

final currentUserProvider = Provider<User?>((ref) {
  // Watch auth state to trigger rebuild when user changes
  ref.watch(authStateProvider);
  return SupabaseService.currentUser;
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier() : super(const AsyncValue.data(null));
  
  String? _lastEmail;
  
  Future<void> signUp(String email, String password) async {
    state = const AsyncValue.loading();
    _lastEmail = email;
    state = await AsyncValue.guard(() async {
      await SupabaseService.signUp(email, password);
    });
  }
  
  Future<void> signIn(String email, String password) async {
    state = const AsyncValue.loading();
    _lastEmail = email;
    try {
      await SupabaseService.signIn(email, password);
      state = const AsyncValue.data(null);
    } catch (e) {
      String errorMessage = e.toString();
      
      // Check if it's a Supabase AuthException
      if (e is AuthException) {
        errorMessage = e.message;
        // Check for expired OTP error
        if (e.statusCode == '403' || 
            e.message.contains('otp_expired') || 
            e.message.contains('Email link is invalid') ||
            e.message.contains('has expired')) {
          state = AsyncValue.error(
            'Email confirmation link expired. Please resend confirmation email.',
            StackTrace.current,
          );
          return;
        }
      } else {
        // Check string representation for expired errors
        if (errorMessage.contains('otp_expired') || 
            errorMessage.contains('Email link is invalid') ||
            errorMessage.contains('has expired') ||
            errorMessage.contains('error_code') && errorMessage.contains('otp_expired')) {
          state = AsyncValue.error(
            'Email confirmation link expired. Please resend confirmation email.',
            StackTrace.current,
          );
          return;
        }
      }
      
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
  
  Future<void> resendConfirmationEmail(String email) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await SupabaseService.resendConfirmationEmail(email);
    });
  }
  
  String? get lastEmail => _lastEmail;
  
  Future<void> signOut() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await SupabaseService.signOut();
    });
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier();
});
