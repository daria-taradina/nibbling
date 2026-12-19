"use client";

import { FormEvent, useState } from "react";
import { useRouter } from "next/navigation";
import { AuthCard } from "@/components/auth/AuthCard";
import { Input } from "@/components/ui/Input";
import { Button } from "@/components/ui/Button";
import { OAuthButtons } from "@/components/auth/OAuthButtons";
import { register, EMAIL_AUTH_ENABLED, ApiError } from "@/lib/api";
import { setToken } from "@/lib/auth";

// There's no real sign-up any more: GitHub, Discord and Google create the
// account on first sign-in. This page only makes email accounts for local
// testing, and disappears when NEXT_PUBLIC_EMAIL_AUTH=false.
export default function RegisterPage() {
  if (!EMAIL_AUTH_ENABLED) {
    return (
      <AuthCard
        title="No sign-up needed"
        subtitle="Sign in with GitHub, Discord or Google. Your account is created automatically."
      >
        <OAuthButtons />
      </AuthCard>
    );
  }
  return <TestAccountForm />;
}

function TestAccountForm() {
  const router = useRouter();
  const [username, setUsername] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    setError(null);

    if (password !== confirmPassword) {
      setError("Passwords don't match.");
      return;
    }

    setLoading(true);
    try {
      const { accessToken } = await register(username, email, password);
      setToken(accessToken);
      router.push("/");
    } catch (err) {
      setError(err instanceof ApiError ? err.message : "Something went wrong. Try again.");
    } finally {
      setLoading(false);
    }
  }

  return (
    <AuthCard
      title="Create a test account"
      subtitle="Email accounts are for local testing. Everyone else signs in with GitHub, Discord or Google."
      footerText="Already have an account?"
      footerLinkText="Log in"
      footerLinkHref="/login"
    >
      <form onSubmit={handleSubmit} className="flex flex-col gap-4">
        <Input
          label="Username"
          name="username"
          autoComplete="username"
          maxLength={30}
          value={username}
          onChange={(e) => setUsername(e.target.value)}
          required
        />
        <Input
          label="Email"
          name="email"
          type="email"
          autoComplete="email"
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          required
        />
        <Input
          label="Password"
          name="password"
          type="password"
          autoComplete="new-password"
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          required
        />
        <Input
          label="Confirm password"
          name="confirmPassword"
          type="password"
          autoComplete="new-password"
          value={confirmPassword}
          onChange={(e) => setConfirmPassword(e.target.value)}
          required
        />

        {error && <p className="text-sm text-red-600 dark:text-red-400">{error}</p>}

        <Button type="submit" loading={loading}>
          Create test account
        </Button>
        <p className="text-xs text-ink-bg/50 dark:text-cream-bg/50">
          No email is sent. The verification link is printed in the server console.
        </p>
      </form>
    </AuthCard>
  );
}
