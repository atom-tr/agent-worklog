---
id: EXAMPLE-1
title: Example - upgrade ingress controller chart
status: in-progress
aliases: [ingress upgrade]
tags: [example, helm]
updated: 2026-01-06
---
# Summary

Upgrade the ingress controller Helm chart one minor version in staging first (src: log.md#2026-01-05).

# Decisions

- Keep the current values.yaml and diff it against upstream defaults locally (src: notes/values-diff.md).

# Working commands

- `helm diff upgrade ingress <repo>/<chart> --version <x.y.z> -f values.yaml -n ingress` (src: log.md#2026-01-06)

# Dead ends

- Bumping two minor versions at once failed the CRD check (src: log.md#2026-01-06)
