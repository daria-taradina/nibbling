package com.nibbling.server.service;

import com.nibbling.server.entity.OAuthAccount;
import com.nibbling.server.entity.User;
import com.nibbling.server.repository.OAuthAccountRepository;
import com.nibbling.server.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.util.Locale;
import java.util.Optional;

@Service
public class OAuthAccountService {

    private static final int MAX_USERNAME_LENGTH = 30;

    private final OAuthAccountRepository oAuthAccountRepository;
    private final UserRepository userRepository;
    private final SecureRandom random = new SecureRandom();

    public OAuthAccountService(OAuthAccountRepository oAuthAccountRepository, UserRepository userRepository) {
        this.oAuthAccountRepository = oAuthAccountRepository;
        this.userRepository = userRepository;
    }

    /**
     * Users are identified by (provider, provider's user id), never by email,
     * so an account without an email (common on Discord) signs in fine.
     *
     * 1. Already linked?                                -> that user.
     * 2. Provider gave a VERIFIED email we already have? -> link to that user.
     * 3. Otherwise                                      -> create a new user
     *    (with the verified email if there is one, or no email at all).
     */
    @Transactional
    public User findOrCreateUser(String provider, String providerUserId, String email,
                                 boolean emailVerified, String usernameHint) {
        if (providerUserId == null || providerUserId.isBlank() || "null".equals(providerUserId)) {
            throw new IllegalArgumentException("Provider did not return a user id");
        }

        Optional<OAuthAccount> linked =
                oAuthAccountRepository.findByProviderAndProviderUserId(provider, providerUserId);
        if (linked.isPresent()) {
            return linked.get().getUser();
        }

        // Only use an email the provider has verified. An unverified one is
        // ignored completely: linking on it would let anyone add someone else's
        // address to a Discord account and take over the matching Nibbling
        // account, and storing it could clash with the real owner's account.
        String verifiedEmail = (email != null && !email.isBlank() && emailVerified)
                ? email.trim().toLowerCase(Locale.ROOT)
                : null;

        User user = null;
        if (verifiedEmail != null) {
            user = userRepository.findByEmail(verifiedEmail)
                    .map(existing -> {
                        if (!existing.isEmailVerified()) {
                            // Someone signed up with this email but never proved they own it.
                            // The provider just proved the real owner is here, so remove the
                            // unproven password to stop a pre-registered account being hijacked.
                            existing.setPassword(null);
                            existing.setEmailVerified(true);
                        }
                        return existing;
                    })
                    .orElse(null);
        }

        if (user == null) {
            User created = new User(uniqueUsername(usernameHint), verifiedEmail, null);
            created.setEmailVerified(verifiedEmail != null);
            user = userRepository.save(created);
        }

        oAuthAccountRepository.save(new OAuthAccount(user, provider, providerUserId));
        return user;
    }

    // Turns "Cool.Coder-99" into "coolcoder99", then adds digits if taken.
    private String uniqueUsername(String hint) {
        String base = hint == null ? "" : hint.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9_]", "");
        if (base.length() < 3) {
            base = "nibbler";
        }
        base = base.substring(0, Math.min(base.length(), MAX_USERNAME_LENGTH - 5));

        String candidate = base;
        for (int attempt = 0; userRepository.existsByUsername(candidate); attempt++) {
            if (attempt >= 20) {
                throw new IllegalStateException("Could not generate a unique username");
            }
            candidate = base + "_" + (1000 + random.nextInt(9000));
        }
        return candidate;
    }
}
