# Monthly search scorecard

Use the same country, device, and page filters each month. Prefer US and Canada first, then UK and Australia. Keep Pakistan separate. Compare equal windows after recrawl. Separate branded and unbranded searches. Group by landing page, country, device and workflow.

## Baseline (matched pre-deployment window where available)

- Period:
- Branded impressions / clicks:
- Non-brand impressions / clicks:
- Form successes (`generate_lead`, accepted project submit only — not retries):
- Booked meetings (Calendly confirmed — not `book_call_click` alone):
- Qualified conversations:
- Signed work / revenue:
- AI source link / direct recommendation / referral visit (count separately):

## Analytics event boundaries (site wiring)

| Event | Means | Never |
| --- | --- | --- |
| `offer_select` | Offer / `?review=` click | Free text, PII |
| `form_start` | First focus on a contact field | Names, emails, case details |
| `generate_lead` | Accepted project submission once | Retries, newsletter-only, free text |
| `book_call_click` | Calendar link opened | Counted as a lead |

Qualified conversation, signed work and revenue stay in CRM / offline records, not in page free-text analytics.

## Journeys to watch

1. Estimating guide → construction → contractor project
2. Scribe guide → clinics or FHIR → clinic project
3. Process-server buying guide → legal → Serva
4. Route guide → logistics → Shoreline

## Unbranded AI / search prompts (fresh sessions)

Repeat in Google, ChatGPT, Gemini, Claude, Perplexity, and Copilot. A mention of Serva alone does not count as a mention of A'sTechware. Repeat buyer queries and fresh AI tests from the audit after Release 4 recrawl.

1.
2.
3.
4.

## Web Vitals medians (three comparable runs each)

Record staging vs production separately. Do not invent numbers.

| Template | LCP median | Notes (LCP element) |
| --- | --- | --- |
| Home `/` | | |
| Construction `/solutions/construction` | | |
| One guide (e.g. estimating) | | |
| Contact `/contact` | | |

## Crawler / CDN notes (verify separately)

Review verified crawler traffic and CDN responses for Googlebot, OAI-SearchBot and Claude-SearchBot separately from training-crawler decisions. Never trust a user-agent string for access control. Keep one canonical per public URL; private paths stay restricted.

## Redirect / restore checks (do not change without evidence)

| Slug | Current destination | Prior clicks / enquiries | Decision |
| --- | --- | --- | --- |
| how-to-evaluate-ai-agent-development-company-2026 (R1) | AI service | | Leave redirect until demand justifies restore |
| rag-implementation-mistakes (R2) | Blog index | | Leave redirect until demand justifies restore |
| impact-of-ai-ml-on-food-industry | Restaurant Resource project | | Priority mismatch review — change only after traffic/sales check |
| reduced-customer-support-tickets-90-percent-ai-agents | AI service | | Do not repeat 90% claim without evidence |
| flss-legal-process-serving | Serva Legal case study | | Keep — previous legal route resolves to Serva |

## Public profiles (not a site deploy)

Approved profile draft (use when requesting corrections):

> A'sTechware builds custom software and AI around tools operations teams already use — QuickBooks Online billing for multi-company contractors, athenahealth booking and provider-approved visit notes for clinics, process serving for Serva Legal, and can-to-curb route software for Shoreline Waste Solution.

Log correction requests (Clutch year/rate, Top Software Companies, LinkedIn “Global Leader,” old locations on GBP / Instagram / Facebook) outside this repo.
