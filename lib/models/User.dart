/**
 * Les modeles sont imutables(final) pour éviter les
 * modifications et facilité les gestion d'etat
 */

class User{
  ///Identifiant unique de l'utilisateur (UUID)
  final String id;
  /// NOM COMPLET DE L'UTILISATEUR
  final String name;
  final String email;
  final String password;
  final String? avatar;
  final DateTime createdAt;
  /// Constructeur
User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.avatar,
     DateTime? createdAt,
}): createdAt = createdAt ?? DateTime.now();
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? avatar,
    DateTime? createdAt,
}){
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt
    );
  }

  /**
   * Convertir l'utilisation en Map pour la serialisation
   Utile pour sauvegarder dans shared preferences ou changer a une API
   */
  Map<String, dynamic>  toMap(){
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'avatar': avatar,
      'createdAt': createdAt
    };
  }

  /**
   * Creer un utilisateurs a l'aise du constructeur factory depuis un Map
   */
  factory User.fronMap(Map<String, dynamic>  map){
    return User(
      id: map['id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      avatar: map['avatar'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String)

    );
  }
  @override
  String toString() {
    // TODO: implement toString
    return 'User(id: $id, name: $name, email: $email)';
  }
}