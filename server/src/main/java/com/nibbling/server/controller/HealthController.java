package com.nibbling.server.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

// Public keep-alive / health check: GET (or HEAD) /api/health -> {"status":"ok"}
//
// Render's free plan puts the server to sleep after 15 minutes with no traffic.
// An uptime monitor (UptimeRobot) and the GitHub Actions workflow in
// .github/workflows/keep-alive.yml ping this every few minutes so it never sleeps.
//
// It deliberately does NOT touch the database, so pings don't keep Neon's
// compute awake (Neon wakes up by itself when a real request needs it).
@RestController
public class HealthController {

    @GetMapping("/api/health")
    public Map<String, String> health() {
        return Map.of("status", "ok");
    }
}
