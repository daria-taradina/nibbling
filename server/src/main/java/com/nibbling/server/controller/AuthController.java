package com.nibbling.server.controller;

import com.nibbling.server.dto.AuthResponse;
import com.nibbling.server.dto.EmailRequest;
import com.nibbling.server.dto.LoginRequest;
import com.nibbling.server.dto.MessageResponse;
import com.nibbling.server.dto.RegisterRequest;
import com.nibbling.server.dto.ResetPasswordRequest;
import com.nibbling.server.dto.TokenRequest;
import com.nibbling.server.dto.UserSummary;
import com.nibbling.server.security.UserPrincipal;
import com.nibbling.server.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;
    // Email + password is for local testing only (see application.properties).
    // When it's off, every email endpoint answers 404 as if it didn't exist.
    private final boolean emailAuthEnabled;

    public AuthController(AuthService authService,
                          @Value("${app.auth.email.enabled:true}") boolean emailAuthEnabled) {
        this.authService = authService;
        this.emailAuthEnabled = emailAuthEnabled;
    }

    private void requireEmailAuth() {
        if (!emailAuthEnabled) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }
    }

    @PostMapping("/register")
    public ResponseEntity<AuthResponse> register(@Valid @RequestBody RegisterRequest request) {
        requireEmailAuth();
        AuthResponse response = authService.register(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(response);
    }

    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(@Valid @RequestBody LoginRequest request) {
        requireEmailAuth();
        return ResponseEntity.ok(authService.login(request));
    }

    // Requires a valid JWT (not in PUBLIC_AUTH_POSTS, and it's a GET anyway).
    @GetMapping("/me")
    public ResponseEntity<UserSummary> me(@AuthenticationPrincipal UserPrincipal principal) {
        return ResponseEntity.ok(authService.getCurrentUser(principal.getId()));
    }

    // ---- Email links (printed to the server log, not emailed) ----

    @PostMapping("/verify-email")
    public ResponseEntity<MessageResponse> verifyEmail(@Valid @RequestBody TokenRequest request) {
        requireEmailAuth();
        authService.verifyEmail(request.token());
        return ResponseEntity.ok(new MessageResponse("Your email is verified"));
    }

    @PostMapping("/resend-verification")
    public ResponseEntity<MessageResponse> resendVerification(@Valid @RequestBody EmailRequest request) {
        requireEmailAuth();
        authService.resendVerification(request.email());
        return ResponseEntity.ok(new MessageResponse(
                "If that account needs verifying, a new link is on its way"));
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<MessageResponse> forgotPassword(@Valid @RequestBody EmailRequest request) {
        requireEmailAuth();
        authService.forgotPassword(request.email());
        return ResponseEntity.ok(new MessageResponse(
                "If an account exists for that email, a reset link is on its way"));
    }

    @PostMapping("/reset-password")
    public ResponseEntity<MessageResponse> resetPassword(@Valid @RequestBody ResetPasswordRequest request) {
        requireEmailAuth();
        authService.resetPassword(request.token(), request.newPassword());
        return ResponseEntity.ok(new MessageResponse("Your password has been updated"));
    }
}
