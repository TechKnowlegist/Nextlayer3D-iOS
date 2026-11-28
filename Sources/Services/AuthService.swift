import Amplify
import Foundation

/// Thin wrapper around Amplify.Auth against the same Cognito user pool the
/// website uses (email as username, email verification) — signing up here
/// creates the exact same kind of account as signing up on nextlayer3d.app.
enum AuthService {

    static func signUp(email: String, password: String) async throws -> Bool {
        let attributes = [AuthUserAttribute(.email, value: email)]
        let options = AuthSignUpRequest.Options(userAttributes: attributes)
        let result = try await Amplify.Auth.signUp(username: email, password: password, options: options)
        if case .confirmUser = result.nextStep {
            return false // needs the emailed confirmation code
        }
        return result.isSignUpComplete
    }

    static func confirmSignUp(email: String, code: String) async throws -> Bool {
        let result = try await Amplify.Auth.confirmSignUp(for: email, confirmationCode: code)
        return result.isSignUpComplete
    }

    static func signIn(email: String, password: String) async throws -> Bool {
        let result = try await Amplify.Auth.signIn(username: email, password: password)
        return result.isSignedIn
    }

    static func signOut() async {
        _ = await Amplify.Auth.signOut()
    }

    // This user pool is configured with email as the username attribute,
    // which means Cognito's own `username` is an opaque internal id (a
    // UUID-like string), not the real email — fetchUserAttributes() is the
    // only place the real email actually lives. Reading username here
    // showed that raw id everywhere (Account screen, Order History/Track
    // Order's customerEmail, and the admin access check), and would have
    // made admin access permanently unresolvable even after being granted
    // by real email in AdminUser/UserRole.
    static func currentUserEmail() async -> String? {
        guard (try? await Amplify.Auth.getCurrentUser()) != nil else { return nil }
        guard let attributes = try? await Amplify.Auth.fetchUserAttributes() else { return nil }
        return attributes.first(where: { $0.key == .email })?.value
    }

    static func isSignedIn() async -> Bool {
        guard let session = try? await Amplify.Auth.fetchAuthSession() else { return false }
        return session.isSignedIn
    }
}
