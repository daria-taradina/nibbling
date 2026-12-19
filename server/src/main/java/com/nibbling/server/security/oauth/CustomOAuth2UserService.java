package com.nibbling.server.security.oauth;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpHeaders;
import org.springframework.security.oauth2.client.userinfo.DefaultOAuth2UserService;
import org.springframework.security.oauth2.client.userinfo.OAuth2UserRequest;
import org.springframework.security.oauth2.core.OAuth2AuthenticationException;
import org.springframework.security.oauth2.core.OAuth2Error;
import org.springframework.security.oauth2.core.user.DefaultOAuth2User;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;

import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Loads the signed-in user's profile from GitHub, Discord or Google and adds a
 * few normalized attributes (ATTR_*) so the success handler can treat every
 * provider the same way. ATTR_EMAIL is optional: it's only set when the
 * provider actually shares an email.
 */
@Service
public class CustomOAuth2UserService extends DefaultOAuth2UserService {

    public static final String ATTR_PROVIDER_ID = "nibbling_provider_id";
    public static final String ATTR_USERNAME = "nibbling_username";
    public static final String ATTR_EMAIL = "nibbling_email";
    public static final String ATTR_EMAIL_VERIFIED = "nibbling_email_verified";

    private static final Logger log = LoggerFactory.getLogger(CustomOAuth2UserService.class);

    private final RestClient githubApi = RestClient.create("https://api.github.com");

    @Override
    public OAuth2User loadUser(OAuth2UserRequest request) throws OAuth2AuthenticationException {
        OAuth2User user = super.loadUser(request);
        String provider = request.getClientRegistration().getRegistrationId();
        Map<String, Object> attrs = new HashMap<>(user.getAttributes());

        switch (provider) {
            case "github" -> {
                attrs.put(ATTR_PROVIDER_ID, String.valueOf(attrs.get("id")));
                attrs.put(ATTR_USERNAME, String.valueOf(attrs.get("login")));
                // GitHub's profile email can be hidden and doesn't say whether it's
                // verified, so ask for the user's primary *verified* email instead.
                String email = fetchGithubVerifiedEmail(request.getAccessToken().getTokenValue());
                if (email != null) {
                    attrs.put(ATTR_EMAIL, email);
                }
                attrs.put(ATTR_EMAIL_VERIFIED, email != null);
            }
            case "discord" -> {
                attrs.put(ATTR_PROVIDER_ID, String.valueOf(attrs.get("id")));
                attrs.put(ATTR_USERNAME, String.valueOf(attrs.get("username")));
                // Discord leaves "email" out (or null) for accounts that signed up
                // with a phone number. That's fine: the account is keyed by "id".
                Object email = attrs.get("email");
                if (email instanceof String s && !s.isBlank()) {
                    attrs.put(ATTR_EMAIL, s);
                }
                attrs.put(ATTR_EMAIL_VERIFIED, Boolean.TRUE.equals(attrs.get("verified")));
            }
            case "google" -> {
                // Google's userinfo endpoint: sub (stable id), name, given_name,
                // email, email_verified. Scope is "profile,email" (no openid) so
                // Spring routes Google through this service, not the OIDC one.
                attrs.put(ATTR_PROVIDER_ID, String.valueOf(attrs.get("sub")));
                Object email = attrs.get("email");
                String emailStr = (email instanceof String s && !s.isBlank()) ? s : null;
                if (emailStr != null) {
                    attrs.put(ATTR_EMAIL, emailStr);
                }
                attrs.put(ATTR_EMAIL_VERIFIED, Boolean.TRUE.equals(attrs.get("email_verified")));
                attrs.put(ATTR_USERNAME, googleUsernameHint(attrs, emailStr));
            }
            default -> throw new OAuth2AuthenticationException(
                    new OAuth2Error("unsupported_provider"), "Unsupported sign-in provider");
        }

        return new DefaultOAuth2User(user.getAuthorities(), attrs, ATTR_PROVIDER_ID);
    }

    // Prefer the part of the email before "@", then the first name, then the full name.
    // OAuthAccountService strips anything that isn't a-z, 0-9 or _.
    private String googleUsernameHint(Map<String, Object> attrs, String email) {
        if (email != null && email.indexOf('@') > 0) {
            return email.substring(0, email.indexOf('@'));
        }
        for (String key : List.of("given_name", "name")) {
            if (attrs.get(key) instanceof String s && !s.isBlank()) {
                return s;
            }
        }
        return null;
    }

    private String fetchGithubVerifiedEmail(String accessToken) {
        try {
            List<Map<String, Object>> emails = githubApi.get()
                    .uri("/user/emails")
                    .header(HttpHeaders.AUTHORIZATION, "Bearer " + accessToken)
                    .header(HttpHeaders.ACCEPT, "application/vnd.github+json")
                    .retrieve()
                    .body(new ParameterizedTypeReference<>() {
                    });
            if (emails == null) {
                return null;
            }
            return emails.stream()
                    .filter(e -> Boolean.TRUE.equals(e.get("verified")))
                    // Primary email first.
                    .sorted(Comparator.comparing(e -> !Boolean.TRUE.equals(e.get("primary"))))
                    .map(e -> (String) e.get("email"))
                    .findFirst()
                    .orElse(null);
        } catch (Exception e) {
            log.warn("Could not load GitHub emails", e);
            return null;
        }
    }
}
