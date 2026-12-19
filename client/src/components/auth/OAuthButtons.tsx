import { Button } from "@/components/ui/Button";
import { GithubIcon } from "@/components/icons/GithubIcon";
import { DiscordIcon } from "@/components/icons/DiscordIcon";
import { GoogleIcon } from "@/components/icons/GoogleIcon";
import { githubLoginUrl, discordLoginUrl, googleLoginUrl } from "@/lib/api";

// The main way in. There's no separate sign-up: the first sign-in with a
// provider creates the Nibbling account automatically.
export function OAuthButtons() {
  return (
    <div className="flex flex-col gap-3">
      <a href={githubLoginUrl()}>
        <Button type="button" variant="oauth">
          <GithubIcon />
          Continue with GitHub
        </Button>
      </a>
      <a href={discordLoginUrl()}>
        <Button type="button" variant="oauth">
          <DiscordIcon />
          Continue with Discord
        </Button>
      </a>
      <a href={googleLoginUrl()}>
        <Button type="button" variant="oauth">
          <GoogleIcon />
          Continue with Google
        </Button>
      </a>
    </div>
  );
}
