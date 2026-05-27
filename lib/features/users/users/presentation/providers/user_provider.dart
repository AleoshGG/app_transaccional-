import 'package:flutter/material.dart';
import '../../domain/usecases/user_register_usecase.dart';
import 'user_ui_state.dart';

class UserProvider extends ChangeNotifier {
  UserUIState _state = UserUIState();

  UserUIState get state => _state;

  final UserRegisterUsecase _userRegisterUsecase;

  UserProvider({required UserRegisterUsecase userRegisterUsecase}) 
    : _userRegisterUsecase = userRegisterUsecase;

  Future<void> register(String email, String password, String confirmPassword) async {
    // Validación inicial de negocio
    if (password != confirmPassword) {
      _state = _state.copyWith(
        status: UserStatus.error,
        errorMessage: 'Las contraseñas no coinciden',
      );
      notifyListeners();
      return;
    }

    _state = _state.copyWith(status: UserStatus.loading);
    notifyListeners();

    try {
      await _userRegisterUsecase.execute(email, password);
      _state = _state.copyWith(status: UserStatus.success);
    } catch (e) {
      _state = _state.copyWith(
        status: UserStatus.error, 
        errorMessage: e.toString()
      );
    } finally {
      notifyListeners();
    }
  }
}
