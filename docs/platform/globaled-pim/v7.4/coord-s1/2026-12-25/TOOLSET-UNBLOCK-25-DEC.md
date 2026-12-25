# Toolsets must not block gap filling (COORD-S1, 25 Dec 2026)

Platform Admin 25 Dec 20:28: "I want to achieve full data gap covered, dont let the toolset be the roadblock. Any permission for firecrawl and openai reach to me."

## Standing rule for every lane (from now)
Any Firecrawl or AI (OpenRouter) permission, limit, top-up or refusal that stops gap filling goes straight to the Platform Admin as one NEEDS-PA line (setting, value now, value needed, why), relayed by COORD-S1 the same hour. No lane waits silently on a limit.

## Live position (25 Dec 20:29)
- Firecrawl: 42,589 credits left on the plan this month; no plan refusal. Last 3 days' refusals are page faults, not limits: no answer 381, Firecrawl 500 165 (both retried in paced batches), dead pages 404 373, robots 19 (respected).
- OpenRouter: balance US$50, floor US$0.50; nothing spent today.
- Settings can be changed only by the Platform Admin signed in on Settings (admin_toolsets_write requires it); COORD-S1 does not go around that check.

## Settings for the Platform Admin to raise (Settings › Toolsets & limits, and Pipeline settings)
| Toolset · setting | Now | Set to | Why |
|---|---|---|---|
| pipeline · unifinder.daily_cap_usd | 2 | 50 | UniFinder drafts readers for every university and field |
| pipeline · unifinder.universities_per_run | 3 | 50 | all universities in a run |
| pipeline · unifinder.calls_per_university | 1 | 5 | one call per field group |
| pipeline · unifinder.sample_pages | 12 | 40 | more evidence pages per draft |
| pipeline · unifinder.page_chars | 12000 | 30000 | whole fee and entry tables in view |
| pipeline · unifinder.max_tokens | 4000 | 8000 | full rule sets with quotes |
| pipeline · unifinder.cap_usd_per_call | 0.05 | 0.25 | larger pages per call |
| openrouter · ondemand_usd_per_day | 10 | 200 | on-demand AI reads |
| openrouter · guard_course_match | 5 | 100 | UniFinder runs on the course-matching service |
| openrouter · guard_adapter_builder | 5 | 50 | adapter proposals |
| openrouter · guard_fee_ai | 5 | 50 | fee tables |
| firecrawl · ondemand_credits_per_day | 40000 | 100000 | on-demand capture |
| firecrawl · daily_budget_total | 40000 | 100000 | room for scheduled reads beside on-demand |
| firecrawl · builder_ai_daily_usd | 5 | 20 | builder proposals |
| pipeline · ondemand.max_universities | 10 | 60 | Admit now across all universities |
| pipeline · ondemand.window_hours | 6 | 24 | on-demand windows last a working day |
| pipeline · ondemand.crawl_first_pages | 200 | 1000 | large universities in one crawl |

Reason to paste: "Platform Admin 25 Dec 2026 20:28: full data gap coverage; toolsets must not block gap filling."

## Account top-ups (the Platform Admin's decision)
- Firecrawl: one full pass of the 42 Australian universities with re-reads is about 25,000 to 35,000 pages; New Zealand and Canada about 15,000 more. Top up or move to a larger plan so at least 100,000 credits are available this month.
- OpenRouter: top up to at least US$150 (low-balance warning at US$10).

## Update 25 Dec 23:34 (Platform Admin)
"Firecrawl we are in 100k plan and lets use open router with this capacity, havnt used it yet."
- No top-ups. Firecrawl 100,000-credit plan, 42,585 left this cycle: enough for the Australian pass (about 25,000 to 35,000 pages). New Zealand and Canada go into the next cycle.
- OpenRouter US$50, unused: UniFinder drafts cost about US$0.05 each; 42 universities x 7 fields is about 300 drafts, about US$15. The US$50 covers Australian readers with room for re-drafts.
- Settings still at old values (checked 23:34). Reduced list sized to the US$50 balance:

| Setting | Now | Set to |
|---|---|---|
| pipeline · unifinder.daily_cap_usd | 2 | 25 |
| pipeline · unifinder.universities_per_run | 3 | 50 |
| pipeline · unifinder.calls_per_university | 1 | 5 |
| pipeline · unifinder.sample_pages | 12 | 40 |
| openrouter · guard_course_match | 5 | 30 |
| openrouter · ondemand_usd_per_day | 10 | 30 |
| pipeline · ondemand.max_universities | 10 | 60 |

Firecrawl daily settings stay (40,000 a day is above what is left this cycle). COORD-S1 paces Firecrawl so the Australian pass fits the 42,585 credits, and stops at 5,000 left for repairs.

## Update 26 Dec 2026, 07:38:28 AEDT (COORD-S1)
- **UniFinder settings: hold off.** Its last six runs failed (three with an OpenRouter 404), at no cost. The gateway asks only the first of the three approved models. Release 229 §2 fixes it; the gateway also has a fixed US$5 a day. Raise the four `unifinder.*` settings and `guard_course_match` after a run succeeds.
- `ondemand.max_universities` and `ondemand_usd_per_day` do not depend on this.
