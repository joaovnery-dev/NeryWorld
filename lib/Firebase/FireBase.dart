import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nery_world/favAndHist/Favoritos.dart';
import 'package:nery_world/favAndHist/Historico.dart';
import "package:nery_world/favAndHist/changeTheme.dart";

class FireSave {
  FirebaseFirestore fire = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;
  ChangeTheme changeTheme = ChangeTheme(isDarkMode: false);
  get uid => auth
      .currentUser
      ?.uid; //aqui vou ver se o usuuario esta logado ou nao,ele e atualizado toda vez que eu o chamo por causa do get

  Future<void> saveUserData(String name, String email) async {
    //
    try {
      await fire.collection('users').doc(uid).set({
        'name': name,
        'email': email,
      });
    } catch (e) {
      print('Erro ao salvar dados do usuário: $e');
    }
  }

  void saveFavorito(Favoritos favorito) async {
    try {
      await fire
          .collection("usuarios")
          .doc(uid)
          .collection("favoritos")
          .add(favorito.toMap());
    } catch (e) {
      print('Erro ao salvar favorito: $e');
    }
  }

  void saveHistorico(Historico historico) async {
    try {
      await fire
          .collection("usuarios")
          .doc(uid)
          .collection("historico")
          .add(historico.toMap());
    } catch (e) {
      print('Erro ao salvar histórico: $e');
    }
  }

  void deleteFavorito(String docId) async {
    try {
      await fire
          .collection("usuarios")
          .doc(uid)
          .collection("favoritos")
          .doc(docId)
          .delete();
    } catch (e) {
      print('Erro ao deletar favorito: $e');
    }
  }

  void Theme() async {
    try {
      await fire
          .collection("usuarios")
          .doc(uid)
          .collection("theme")
          .doc(uid)
          .set({'isDarkMode': changeTheme.isDarkMode});
    } catch (e) {
      print('Erro ao salvar tema: $e');
    }
  }
}
