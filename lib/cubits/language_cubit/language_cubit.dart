import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_state.dart';

class LanguageCubit extends Cubit<LanguageState> {
  /// Starts in the language main() already read from storage
  /// ([CacheHelper.currentLang]), so the first frame is never in the wrong
  /// language.
  LanguageCubit() : super(LanguageInitial(Locale(CacheHelper.currentLang))) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final code = await CacheHelper.getAppLang();
    if (code != state.locale.languageCode) {
      emit(LanguageChanged(Locale(code)));
    }
  }

  Future<void> setLanguage(Locale locale) async {
    await CacheHelper.changeAppLang(locale.languageCode);
    emit(LanguageChanged(Locale(CacheHelper.currentLang)));
  }
}
