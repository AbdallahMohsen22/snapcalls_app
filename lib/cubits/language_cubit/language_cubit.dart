import 'package:bloc/bloc.dart';
import 'package:snapcalls_app/core/constants/cache_constants.dart';
import 'package:snapcalls_app/core/helpers/cache_helper.dart';
import 'package:snapcalls_app/cubits/language_cubit/language_state.dart';
import 'package:flutter/material.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(const LanguageInitial(Locale('ar'))) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final code = await CacheHelper.getData(CacheConstants.appLang);
    if (code is String && code.isNotEmpty) {
      emit(LanguageChanged(Locale(code)));
    }
  }

  Future<void> toggleLanguage() async {
    final current = state.locale.languageCode;
    final newLocale = current == 'ar' ? const Locale('en') : const Locale('ar');
    await setLanguage(newLocale);
  }

  Future<void> setLanguage(Locale locale) async {
    await CacheHelper.setData(CacheConstants.appLang, locale.languageCode);
    emit(LanguageChanged(locale));
  }
}
