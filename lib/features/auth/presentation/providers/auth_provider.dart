import 'package:flutter/material.dart';
import '../../domain/usecases/sign_in_use_case.dart';
import 'auth_ui_state.dart';

class AuthProvider extends ChangeNotifier {
  final SignInUseCase _signInUseCase;
  AuthUIState _state = AuthUIState();

  AuthProvider({required SignInUseCase signInUseCase}) 
    : _signInUseCase = signInUseCase;

  AuthUIState get state => _state;

  Future<void> login(String email, String password) async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();

    try {
      await _signInUseCase.execute(email, password);
      _state = _state.copyWith(status: AuthStatus.success);
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error, 
        errorMessage: e.toString()
      );
    } finally {
      notifyListeners();
    }
  }
}
