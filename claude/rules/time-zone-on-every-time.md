# Every time of day carries its time zone

Whenever you write a time of day, whatever the medium: the conversation, a Slack message, a
Linear ticket, an MR, a post-mortem, a table.

- Put the zone right after the time: `10:20 UTC`, `11:20 CET`, `14:05 CEST`. Never a bare `11:20`.
- Use one of three zones only: **UTC**, **CET** or **CEST**.
- Pick CET or CEST from the date, not by habit. Paris is on CEST from the last Sunday of March to
  the last Sunday of October, and on CET the rest of the year. Writing `CET` in July is wrong.
- Observability tools (Datadog, Graylog, RabbitMQ, Sentry) return UTC. When you convert a time to
  Paris time, say so or give both (`10:20 UTC / 11:20 CET`), so nobody shifts it a second time.
- In a table, a column of times names its zone in the header (`Heure UTC`). Then the cells may stay
  bare.
- A time range names its zone once, at the end: `10:20–10:40 UTC`.
