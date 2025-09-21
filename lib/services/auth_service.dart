
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream para verificar o estado de autenticação do usuário
  Stream<User?> get user => _auth.authStateChanges();

  //*Login com Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      print("Iniciando login com Google...");
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      print("GoogleSignInAccount: $googleUser");

      if (googleUser == null) {
        // O usuário cancelou o login
        print("Usuário cancelou o login com Google.");
        return null;
      }

      print("Obtendo autenticação do Google...");
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      print("GoogleSignInAuthentication: $googleAuth");

      final AuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      print("AuthCredential criada.");

      print("Fazendo login com a credencial no Firebase...");
      final UserCredential userCredential = await _auth.signInWithCredential(credential);
      final User? user = userCredential.user;
      print("Login com Firebase bem-sucedido: ${user?.displayName}");

      if (user != null) {
        print("Atualizando dados do usuário no Firestore...");
        await _updateUserData(user);
        print("Dados do usuário atualizados.");
      }

      return userCredential;
    } catch (e) {
      print("Erro durante o login com Google: $e");
      return null;
    }
  } 

  // Salvar dados do usuário no Firestore
  Future<void> _updateUserData(User user) async {
    final DocumentReference userRef = _firestore.collection('users').doc(user.uid);

    final DocumentSnapshot userDoc = await userRef.get();

    if (!userDoc.exists) {
      // Se o usuário não existe, cria o documento
      await userRef.set({
        'uid': user.uid,
        'email': user.email,
        'displayName': user.displayName,
        'photoURL': user.photoURL,
        'lastSeen': DateTime.now(),
        'isAdmin': false, // Por padrão, ninguém é admin
      });
    } else {
      // Se o usuário já existe, apenas atualiza a data do último login
      await userRef.update({
        'lastSeen': DateTime.now(),
      });
    }
  }

  // Verificar se o usuário é administrador
  Future<bool> isAdmin() async {
    final User? currentUser = _auth.currentUser;
    if (currentUser == null) {
      return false;
    }

    final DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUser.uid).get();

    if (userDoc.exists && userDoc.data() != null) {
      final data = userDoc.data() as Map<String, dynamic>;
      return data.containsKey('isAdmin') && data['isAdmin'] == true;
    }

    return false;
  }

  // Logout
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
