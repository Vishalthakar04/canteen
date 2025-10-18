abstract class AuthRepository {
  // Add this new method
  Future<void> signInWithGoogle();

  // ... other methods like signInWithEmail, etc.
}