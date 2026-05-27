enum AuthStatus { initial, loading, success, error }

class AuthUIState {
  final AuthStatus status;
  final String? errorMessage;

  AuthUIState({
    this.status = AuthStatus.initial,
    this.errorMessage,
  });

  AuthUIState copyWith({
    AuthStatus? status,
    String? errorMessage,
  }) {
    return AuthUIState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
