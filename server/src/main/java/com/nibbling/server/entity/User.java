package com.nibbling.server.entity;

import jakarta.persistence.*;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "id", updatable = false, nullable = false)
    private UUID id;

    @Column(name = "username", length = 30, nullable = false, unique = true)
    private String username;

    // Nullable: Discord (and sometimes GitHub/Google) accounts don't share a
    // verified email. Those users are identified by their linked OAuthAccount.
    // Postgres allows many NULLs in a UNIQUE column, so this stays unique.
    // Existing databases are patched by data/00_schema_patches.sql on startup.
    @Column(name = "email", length = 255, unique = true)
    private String email;

    // Nullable on purpose: once GitHub OAuth lands, those accounts won't have
    // a local password. Never expose this field in a DTO or log line.
    @Column(name = "password")
    private String password;

    // Flip this from the email-verification flow once it exists; defaults to
    // false so unverified accounts are distinguishable from day one.
    @Column(name = "email_verified", nullable = false)
    private boolean emailVerified = false;

    @CreationTimestamp
    @Column(name = "created_at", updatable = false, nullable = false)
    private LocalDateTime createdAt;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    protected User() {
        // required by JPA
    }

    public User(String username, String email, String password) {
        this.username = username;
        this.email = email;
        this.password = password;
    }

    public UUID getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public boolean isEmailVerified() {
        return emailVerified;
    }

    public void setEmailVerified(boolean emailVerified) {
        this.emailVerified = emailVerified;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
}
