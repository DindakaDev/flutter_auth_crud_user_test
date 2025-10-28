import 'package:easy_localization/easy_localization.dart';

class AppStrings {
  AppStrings._();

  // Auth
  static String get authLoginTitle => 'auth_login_title'.tr();
  static String get authEmailLabel => 'auth_email_label'.tr();
  static String get authEmailHint => 'auth_email_hint'.tr();
  static String get authEmailError => 'auth_email_error'.tr();
  static String get authPasswordLabel => 'auth_password_label'.tr();
  static String get authPasswordHint => 'auth_password_hint'.tr();
  static String get authPasswordError => 'auth_password_error'.tr();
  static String get authButtonEnter => 'auth_button_enter'.tr();
  static String get authFillAllFields => 'auth_fill_all_fields'.tr();

  // Users
  static String get usersTitle => 'users_title'.tr();
  static String get usersAdd => 'users_add'.tr();
  static String get usersEdit => 'users_edit'.tr();
  static String get usersNameLabel => 'users_name_label'.tr();
  static String get usersNameHint => 'users_name_hint'.tr();
  static String get usersAgeLabel => 'users_age_label'.tr();
  static String get usersAgeHint => 'users_age_hint'.tr();
  static String get usersAgeParam => 'users_age_param'.tr();
  static String get usersCreated => 'users_created'.tr();
  static String get usersUpdated => 'users_updated'.tr();
  static String get usersAddTitle => 'users_add_title'.tr();
  static String get usersEditTitle => 'users_edit_title'.tr();
  static String get usersSavedSuccess => 'users_saved_success'.tr();
  static String get usersEmpty => 'users_empty'.tr();

  // Common
  static String get commonSave => 'common_save'.tr();
  static String get commonCancel => 'common_cancel'.tr();
  static String get commonEdit => 'common_edit'.tr();
  static String get commonDelete => 'common_delete'.tr();
  static String get commonLoading => 'common_loading'.tr();
  static String get commonError => 'common_error'.tr();
  static String get commonSuccess => 'common_success'.tr();
  static String get commonRetry => 'common_retry'.tr();
  static String get commonNotKnown => 'common_not_known'.tr();
  static String get commonDeleteConfirmationTitle => 'common_delete_confirmation_title'.tr();
  static String get commonDeleteMessage => 'common_delete_message'.tr();

  // Método genérico para strings con parámetros
  static String trWithParams(String key, Map<String, String> params) {
    return key.tr(namedArgs: params);
  }
}