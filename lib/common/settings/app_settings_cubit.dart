import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Text size options normal / large / extra large.
enum AppTextSize {
  normal(1.0),
  large(1.15),
  extraLarge(1.3);

  const AppTextSize(this.scale);
  final double scale;
}

class AppSettingsState extends Equatable {
  // null until the user picks a language on first open
  final Locale? locale;
  final AppTextSize textSize;
  final bool notificationsEnabled;

  const AppSettingsState({
    this.locale,
    this.textSize = AppTextSize.normal,
    this.notificationsEnabled = true,
  });

  bool get hasChosenLanguage => locale != null;

  // Nepali is the default UI language until a choice is made.
  Locale get effectiveLocale => locale ?? const Locale('ne');

  AppSettingsState copyWith({
    Locale? locale,
    AppTextSize? textSize,
    bool? notificationsEnabled,
    bool? questionRepliesEnabled,
    bool? wifiOnlyPhotoUploads,
  }) => AppSettingsState(
    locale: locale ?? this.locale,
    textSize: textSize ?? this.textSize,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
  );

  @override
  List<Object?> get props => [locale, textSize, notificationsEnabled];
}

// Global, persisted app settings.

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit() : super(const AppSettingsState());

  static const _kLocale = 'settings.locale';
  static const _kTextSize = 'settings.text_size';
  static const _kNotificationsEnabled = 'settings.notifications_enabled';

  static const supportedLocales = [Locale('ne'), Locale('en')];

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_kLocale);
      final size = prefs.getString(_kTextSize);
      emit(
        AppSettingsState(
          locale: code == null ? null : Locale(code),
          textSize: AppTextSize.values.firstWhere(
            (e) => e.name == size,
            orElse: () => AppTextSize.normal,
          ),
          notificationsEnabled: prefs.getBool(_kNotificationsEnabled) ?? true,
        ),
      );
    } catch (_) {
      // Keep defaults.
    }
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLocale, locale.languageCode);
    emit(state.copyWith(locale: locale));
  }

  Future<void> setTextSize(AppTextSize size) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kTextSize, size.name);
    emit(state.copyWith(textSize: size));
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kNotificationsEnabled, enabled);
    emit(state.copyWith(notificationsEnabled: enabled));
  }
}
