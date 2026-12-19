"use client";

import { FormEvent, Suspense, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { AuthCard } from "@/components/auth/AuthCard";
import { OAuthButtons } from "@/components/auth/OAuthButtons";
import { Input } from "@/components/ui/Input";
import { Button } from "@/components/ui/Button";
import { setToken } from "@/lib/auth";
import { login, EMAIL_AUTH_ENABLED, OAUTH_ERROR_MESSAGES, ApiError } from "@/lib/api";

// Email + password, kept for local testing only (see EMAIL_AUTH_ENABLED).
function EmailLoginForm({ onError }: { onError: (message: string | null) => void }) {
  const router = useRouter();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [loading, setLoading] = useState(false);

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    onError(null);
    setLoading(true);
    try {
      const { accessToken } = await login(email, password);
      // MVP: localStorage is simplest to wire today. Once the backend can
      // set an httpOnly cookie on /api/auth/login, switch to that instead —
      // it's not readable by JS, so it holds up better against XSS.
      setToken(accessToken);
      router.push("/");
    } catch (err) {
      onError(err instanceof ApiError ? err.message : "Something went wrong. Try again.");
    } finally {
      setLoading(false);
    }
  }

  return (
    <form onSubmit={handleSubmit} className="flex flex-col gap-4">
      {/* The backend logs in by email only, so this field asks for email. */}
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
        autoComplete="current-password"
        value={password}
        onChange={(e) => setPassword(e.target.value)}
        required
      />

      <div className="-mt-2 flex justify-between text-sm">
        <Link href="/register" className="text-green-600 hover:underline dark:text-green-400">
          Create a test account
        </Link>
        <Link href="/forgot-password" className="text-green-600 hover:underline dark:text-green-400">
          Forgot password?
        </Link>
      </div>

      <Button type="submit" loading={loading}>
        Log in with email
      </Button>
    </form>
  );
}

function LoginContent() {
  const searchParams = useSearchParams();
  const [error, setError] = useState<string | null>(null);

  // GitHub/Discord/Google sign-in sends us back with ?error=... — derived, not stored.
  const oauthCode = searchParams.get("error");
  const oauthError = oauthCode ? (OAUTH_ERROR_MESSAGES[oauthCode] ?? OAUTH_ERROR_MESSAGES.oauth) : null;
  const shownError = error ?? oauthError;

  return (
    <AuthCard
      title="Welcome to Nibbling!"
      subtitle="Solve today's challenge and keep your streak going."
      footerText="New here? Just pick one above. Your account is created the first time you sign in."
    >
      <OAuthButtons />

      {shownError && <p className="mt-4 text-sm text-red-600 dark:text-red-400">{shownError}</p>}

      {EMAIL_AUTH_ENABLED && (
        <>
          <div className="my-5 flex items-center gap-3">
            <div className="h-px flex-1 bg-cream-border dark:bg-ink-border" />
            <span className="text-xs text-ink-bg/40 dark:text-cream-bg/40">or use email (testing)</span>
            <div className="h-px flex-1 bg-cream-border dark:bg-ink-border" />
          </div>
          <EmailLoginForm onError={setError} />
        </>
      )}
    </AuthCard>
  );
}

export default function LoginPage() {
  return (
    <Suspense>
      <LoginContent />
    </Suspense>
  );
}
