package com.nibbling.server.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

// Email login is only kept for local testing, so nothing is actually sent
// (Resend was removed). Verification and password-reset links are printed to
// the server console instead: copy the link from the log into the browser.
//
// If real email is ever needed again, this is the only class to change.
@Service
public class EmailService {

    private static final Logger log = LoggerFactory.getLogger(EmailService.class);

    private final String frontendUrl;

    public EmailService(@Value("${app.frontend-url}") String frontendUrl) {
        this.frontendUrl = frontendUrl;
    }

    public void sendVerificationEmail(String to, String username, String token) {
        String link = frontendUrl + "/verify-email?token=" + token;
        logLink("Verify email", to, link);
    }

    public void sendPasswordResetEmail(String to, String username, String token) {
        String link = frontendUrl + "/reset-password?token=" + token;
        logLink("Password reset", to, link);
    }

    // Never throws: a "failed" email shouldn't break sign-up, and the
    // forgot-password response must look the same either way.
    private void logLink(String what, String to, String link) {
        log.info("[email not sent - local testing] {} for {}: {}", what, to, link);
    }
}
