# Release 4 handoff

Environment tested: local request specs with Ruby 3.1.3 (`bundle exec rspec`). Prepared patch ≠ live deploy. Ahmad controls production publish.

## Change 1 — Titles and public writing

- **Commit:** `3b4b62b` — Fix double-brand titles and remove buyer-facing editorial instructions.
- **Rollback:** `git revert 3b4b62b`
- **Changed:** industry construction/legal/logistics/healthcare (+ related industry/service pages), about/reviews titles, integration catalog QBO/FHIR/Stripe/migration, related_links partial + Stripe/migration labels, listed case studies and blog bodies, new `spec/requests/release4_titles_and_copy_spec.rb`.
- **Visible before → after (five title failures):** each emitted `… | A'sTechware | A'sTechware` in document/OG/Twitter; now `BASE | A'sTechware` once.
- **Tests:** `bundle exec rspec spec/requests/release4_titles_and_copy_spec.rb` — 10 examples, 0 failures.
- **Unverified / out of scope:** Clutch 2020 vs About 2022, office vs engineering location claims, new OG screenshots, private-clinics absolute compliance (none found; left careful HIPAA disclaimer).

## Change 2 — First visit and shared layout

- **Commit:** `b1eab91` — Put proof earlier on the first visit and fix shared mobile layout.
- **Rollback:** `git revert b1eab91`
- **Changed:** homepage order (verified result + featured work under logos), contact dual CTAs + review wording, workflow offer asides, construction invoice stacked mobile decisions, blog hero contain + category beside title, shared CSS (tools @430px, table swipe cue, navy inline links, shorter case-study/integration hero gap), `spec/requests/release4_first_visit_spec.rb`.
- **Tests:** `bundle exec rspec spec/requests/release4_first_visit_spec.rb spec/requests/workflow_offers_spec.rb` — 14 examples, 0 failures.
- **Visual checks still needed on device:** 320–1920 widths; nine article covers; invoice table at 390px; iOS Safari and Android Chrome separately from emulation.
- **Unverified:** per-page OG images (still global `/og-image.png` until approved assets exist); optional stable homepage H1 not applied (rotating H1 retained).

## Change 3 — Performance, search access, measurement

- **Commit:** Tighten public performance hygiene and measurement boundaries. (`git log -1 --grep='performance hygiene' --format='%h'`)
- **Rollback:** `git revert` that commit only.
- **Changed:** remove public Testly script; drop duplicate importmap shim + duplicate application module tag; load Slick/Swiper only when the template opts in; logo width/height + aspect-ratio; analytics boundary comments; scorecard fields; production profiler regression spec; Serva redirect smoke.
- **Tests:** `bundle exec rspec spec/requests/release4_perf_hygiene_spec.rb` (and related).
- **Lighthouse medians:** record in `docs/search-monthly-scorecard.md` on staging/production after deploy — not invented here.
- **Profiler:** development-only + 410 on `/mini-profiler-resources`; production HTML must not include mini-profiler markup.
- **Unverified until production check:** CDN responses for Googlebot / OAI-SearchBot / Claude-SearchBot; RUM vs lab LCP comparison.
