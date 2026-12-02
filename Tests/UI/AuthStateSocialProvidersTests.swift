#if os(iOS) || os(macOS)

@testable import ClerkKit
@testable import ClerkKitUI
import Testing

struct AuthStateSocialProvidersTests {
  private let instance: [OAuthProvider] = [.apple, .github, .google]

  @Test
  func showsEveryProviderByDefault() {
    #expect(AuthState.visibleSocialProviders(instance, hidesAll: false, hidden: []) == instance)
  }

  @Test
  func hidesEveryProvider() {
    #expect(AuthState.visibleSocialProviders(instance, hidesAll: true, hidden: []).isEmpty)
  }

  @Test
  func hidesOnlyTheProvidersTheAppShows() {
    let visible = AuthState.visibleSocialProviders(instance, hidesAll: false, hidden: ["oauth_apple", "oauth_google"])
    #expect(visible == [.github])
  }
}

#endif
