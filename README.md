# VoiceSetu — Bridging Voices and Governance

Voice-first civic grievance preparation for India. Independent prototype, not a government service. No complaints are automatically filed.

## Run
```sh
docker compose up --build
```
Open http://localhost:8080 in Chrome. No API keys or .env required. Alternatively, run `python -m http.server 8080` from the repository root.

Choose English, Hindi or Marathi; tap the microphone, describe an issue, answer spoken follow-ups, review and confirm the draft, then open the suggested official portal. The browser speech service may require internet and microphone permission. Text fallback is available. Processing is deterministic, not an LLM. Language/recognition quality varies by device.

## Scope
Mumbai municipal road, streetlight, garbage and water complaints; Maharashtra ration card grievances. Other jurisdictions require manual verification. Official links are a curated directory, not live government API integrations. The user must complete official filing themselves.

## Privacy
No backend collection, no persistent complaint storage, no credentials. Browser speech recognition may transmit audio to its provider. Avoid sensitive identifiers. Reset clears the session.

## Testing
Run `node --test engine.test.js` with Node 20+. Test live microphone manually in Chrome on localhost or HTTPS. See DEMO.md for recording instructions.
