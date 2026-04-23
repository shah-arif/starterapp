import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/update/domain/entities/app_version_entity.dart';
import 'package:starterapp/core/update/domain/usecases/get_app_version_usecase.dart';

part 'splash_provider.freezed.dart';
part 'splash_provider.g.dart';

@freezed
sealed class SplashState with _$SplashState {
  const factory SplashState.loading() = SplashStateLoading;
  const factory SplashState.ready() = SplashStateReady;
  const factory SplashState.updateAvailable({
    required PlatformVersionEntity version,
    required bool forceUpdate,
  }) = SplashStateUpdateAvailable;
  const factory SplashState.maintenance({required String notice}) =
      SplashStateMaintenance;
  const factory SplashState.terminated({required String notice}) =
      SplashStateTerminated;
  const factory SplashState.error({required String message}) = SplashStateError;
}

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  SplashState build() => const SplashState.loading();

  Future<void> initialize({
    required String currentInstalledVersion,
    required bool isIos,
  }) async {
    state = const SplashState.loading();

    // Minimum splash duration runs in parallel with the API call
    final minimumSplash = Future<void>.delayed(const Duration(seconds: 2));
    final result = await ref.read(getAppVersionUsecaseProvider).call();
    await minimumSplash;

    state = result.fold(
      (failure) => SplashState.error(message: failure.message),
      (appVersion) => _resolveState(
        appVersion,
        currentInstalledVersion,
        isIos,
      ),
    );
  }

  SplashState _resolveState(
    AppVersionEntity appVersion,
    String currentInstalledVersion,
    bool isIos,
  ) {
    final platform = isIos ? appVersion.appStore : appVersion.playStore;

    if (platform.isTerminated) {
      return SplashState.terminated(notice: platform.notice);
    }

    if (platform.isMaintenance) {
      return SplashState.maintenance(notice: platform.notice);
    }

    final installed = _toVersionInt(currentInstalledVersion);
    final current = _toVersionInt(platform.currentVersion);
    final minimum = _toVersionInt(platform.minimumVersion);

    final forceUpdate = platform.forceUpdate || installed < minimum;

    if (installed < current) {
      return SplashState.updateAvailable(
        version: platform,
        forceUpdate: forceUpdate,
      );
    }

    return const SplashState.ready();
  }

  int _toVersionInt(String version) {
    try {
      return version
          .split('.')
          .map(int.parse)
          .fold(0, (acc, v) => acc * 1000 + v);
    } catch (_) {
      return 0;
    }
  }
}