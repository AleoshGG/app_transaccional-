enum UserStatus { initial, loading, success, error }

class UserUIState {
  final UserStatus status;
  final String? errorMessage;

  UserUIState({
    this.status = UserStatus.initial,
    this.errorMessage,
  });

  UserUIState copyWith({
    UserStatus? status,
    String? errorMessage,
  }) {
    return UserUIState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
