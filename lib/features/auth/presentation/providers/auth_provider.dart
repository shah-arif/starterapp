import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../../../core/utils/logger.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<User?> build() async {
    return await _checkAuthStatus();
  }

  Future<User?> _checkAuthStatus() async {
    final repository = ref.read(authRepositoryProvider);
    final result = await repository.getCurrentUser();

    return result.fold((failure) {
      AppLogger.error('Auth check failed: ${failure.message}');
      return null;
    }, (userOption) => userOption.toNullable());
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    final useCase = ref.read(loginUseCaseProvider);
    final result = await useCase(email, password);

    state = await AsyncValue.guard(() async {
      return result.fold(
        (failure) => throw Exception(failure.message),
        (user) => user,
      );
    });
  }

  Future<void> register(String email, String password, String name) async {
    state = const AsyncValue.loading();

    final useCase = ref.read(registerUseCaseProvider);
    final result = await useCase(email, password, name);

    state = await AsyncValue.guard(() async {
      return result.fold(
        (failure) => throw Exception(failure.message),
        (user) => user,
      );
    });
  }

  Future<void> logout() async {
    final useCase = ref.read(logoutUseCaseProvider);
    await useCase();
    state = const AsyncValue.data(null);
  }
}
