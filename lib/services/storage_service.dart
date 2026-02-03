import 'package:shared_preferences/shared_preferences.dart';

/**
 * Patern singleton
 * Pour avoir Une seule instance
 */

class StorageService{
  //===== Singleton========
  /// Instance unique (privé)
  static StorageService? _instance;
  static StorageService get instance{
    _instance ??= StorageService._();
    return _instance!;
  }

  /// Constructeur Privé
 StorageService._();
  //=====Shared preferences ========
  /**
   * Shared preferences utilisent des opérations Asynchrone
   * car il utilise lit/ecrit sur le disque
   * le mot clé await attend que l'opération se terraine
   * le fanfonction doit etre marque asys et restaurer un future
   * les variables doivent etre marqué par late
   */
  late SharedPreferences _prefs;
 ///Indicateur d'initialisation
  bool _initialized = false;
  Future<void> init() async{
    if(_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }
//======== Clé de Stockage ===========
  static const String _keyOnboardingComplete = 'onboarding_complete';

  bool get isOnboardingComplete{
    return _prefs.getBool(_keyOnboardingComplete) ?? false;

  }
}