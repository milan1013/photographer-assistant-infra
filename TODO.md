# Pre-Production Checklist

> **Tracked in Linear:** [FotoMil Web project](https://linear.app/fotomil/project/fotomil-web-6d215bed79e6) — team `FOT`. This file is kept as the historical checklist; new work and status updates happen in Linear.

## Done
- [x] Buy a domain — **fotomil.xyz** purchased
- [x] Set `APP_URL` to `https://fotomil.xyz`
- [x] Set `CORS_ORIGINS` to `["https://fotomil.xyz"]`
- [x] Set `EMAIL_FROM` to `FotoMil <noreply@fotomil.xyz>`
- [x] Set strong `POSTGRES_PASSWORD`
- [x] Deploy to Cloudflare Tunnel with custom domain
- [x] Auth0 integration (Google, GitHub, email login)
- [x] Sentry SDK integrated (backend + frontend)
- [x] Security headers in nginx
- [x] Non-root Docker user
- [x] E2E tests migrated to Playwright (8 test suites)

## Still TODO

### Critical
- [ ] Configure Sentry DSN env vars (backend: `SENTRY_DSN`, frontend: `VITE_SENTRY_DSN`)
- [ ] Verify `fotomil.xyz` domain in Resend for email delivery
- [ ] Rotate `RESEND_API_KEY` — old one was exposed in `.env.prod`
- [ ] Push latest code to all 3 repos (backend, frontend, infra)

### Security
- [ ] Add `Strict-Transport-Security` header to nginx
- [ ] Add `Content-Security-Policy` header to nginx

### Infrastructure
- [ ] Install Cloudflare Tunnel as Windows service (currently stops when terminal closes)
- [ ] Set up automated PostgreSQL backups
- [ ] Add health check monitoring / uptime alerts

### Features
- [ ] Image lazy loading optimization (code splitting for large JS bundle)
- [ ] PWA support (offline access, installable)
- [ ] Notification emails (gallery shared, new comments)
- [ ] Bulk download progress indicator
- [ ] Admin dashboard (user stats, storage usage)

### UX
- [ ] Better loading states and progress trackers
- [ ] Animations — decide yes/no, implement if yes
- [ ] Different theme options (beyond light/dark)
