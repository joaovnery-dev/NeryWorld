import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth fire =
      FirebaseAuth.instance; //instanciei meu firebase auth

  Stream<User?> get userChanges => fire.authStateChanges();
  Future<String?> login(String email, String password) async {
    try {
      await fire.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return 'Usuário não encontrado';
        case 'wrong-password':
          return 'Senha incorreta';
        case 'invalid-email':
          return 'Email inválido';

        default:
          return 'Erro desconhecido: ${e.message}';
      }
    }
  }

  Future<String?> registro(String email, String password, String name) async {
    try {
      await fire.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await fire.currentUser?.updateDisplayName(name);
      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'Email já está em uso';
        case 'invalid-email':
          return 'Email inválido';
        case 'weak-password':
          return 'Senha fraca';
        default:
          return 'Erro desconhecido: ${e.message}';
      }
    }
  }

  Future<void> logout() async {
    await fire.signOut();
  }
}
