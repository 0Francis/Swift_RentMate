import Foundation
import FirebaseAuth

final class AuthService {
    static let shared = AuthService()
    private init() {}

    // Sign up
    func signUp(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let user = result?.user else { return }
            completion(.success(user))
        }
    }

    // Log in
    func signIn(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let user = result?.user else { return }
            completion(.success(user))
        }
    }

    // Log out
    func signOut() {
        try? Auth.auth().signOut()
    }

    // Check if user is logged in
    func isLoggedIn() -> Bool {
        return Auth.auth().currentUser != nil
    }
}
