# VoiceSetu — Bridging Voices and Governance

Voice-first civic grievance assistance for India. Independent prototype; not a government service.

## Start (no keys needed)
```sh
docker compose up --build
```
Open http://localhost:8080 in Chrome. Alternatively install Node.js 22+ and run `node server.js`. Python static hosting still supports the browser-only workflow but not the backend features.

## Optional cloud services
Copy .env.example to .env and set SARVAM_API_KEY (speech recognition and synthesis) and GEMINI_API_KEY (structured complaint extraction). Docker Compose reads these variables. For local Node use `node --env-file=.env server.js`. Keys stay server-side; never commit them. Restart after configuration. Enable the relevant cloud checkboxes on the home screen. Sarvam/Gemini availability, quota and billing depend on your accounts. Without keys the browser speech and deterministic rules remain usable. Browser and cloud voice quality vary; use text fallback if unavailable.

## Filing
Select language, record a grievance, answer missing facts, review the draft and confirm. A six-step spoken filing guide then appears for supported jurisdictions. For Maharashtra ration complaints, it uses the public RCMS form (https://rcms.mahafood.gov.in/, reviewed 30 November 2026), and asks for a specific problem if the complaint is only a category. Aadhaar, OTP and CAPTCHA must be completed directly on RCMS. It opens the official entry page, provides copy-ready complaint text, explains authentication, field entry, review, submission and acknowledgment. The optional backend checks the allowlisted official entry page HTTP availability; it does not inspect authenticated forms. A reference typed by the citizen is not verified and is retained only in the current page. The guide is generic rather than a guaranteed live portal walkthrough; actual fields may differ. No automatic filling, CAPTCHA bypass, official submission or tracking integration. Supported routes: Mumbai municipal issues and Maharashtra ration card issues. Unknown jurisdictions are not guessed.

## Privacy
Cloud options explicitly opt in to provider processing. Avoid identifiers, passwords and OTPs. Audio and text are not stored by the application; provider policies apply. Reset clears the session. Public deployments should add abuse prevention and review quotas before enabling paid keys. 

## Testing
`node --test engine.test.js`; `node --check server.js`; `node --check upgrade.js`. Test microphone on localhost/HTTPS manually. See DEMO.md. Cloud providers and official government links require live verification; no claim of successful official filing.
