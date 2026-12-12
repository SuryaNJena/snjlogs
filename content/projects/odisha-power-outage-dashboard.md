+++
title = "Odisha power outage dashboard"
date = "2025-01-04"
description = "A live map of planned and ongoing power outages in Odisha, with crowd reports, district reliability indices and an analytics pipeline behind it."
tags = ["nextjs", "go", "python", "postgresql", "docker"]
weight = 20
hideComments = true
+++

The Odisha dashboard maps planned and ongoing power outages district by
district. Alongside the official feed, people can report an outage from their
locality, and those reports feed a near-real-time view of what is actually
dark.

- outage map with district heat, filters and a date/time knob
- crowd reports, active alerts and per-minute trends
- 7/30/90-day SAIDI, SAIFI, CAIDI and ASAI by district
- PostgreSQL-backed history, with a committed snapshot fallback when the home
  server is offline

The frontend is a Next.js static export and the API is Go. The full analytics
stack adds Airflow, dbt, Kafka, Flink and Spark, but the public app runs from
the home server behind a Cloudflare Tunnel.

[Open the dashboard](https://odishablackouts.356189.xyz) · [GitHub Pages build](https://suryanjena.github.io/odisha-power-outage-dashboard/) · [Source on GitHub](https://github.com/SuryaNJena/odisha-power-outage-dashboard)
