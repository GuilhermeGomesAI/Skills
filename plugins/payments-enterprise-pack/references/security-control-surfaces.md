# Security Control Surfaces In Payments

## Tool Surface Map

| Control family | What it covers | Typical tools or standards | What it protects |
|---|---|---|---|
| `Data governance and DLP` | classification, labels, retention, eDiscovery, insider risk | Microsoft Purview, enterprise DLP controls | email, Teams, SharePoint, OneDrive, endpoints, exported BI data |
| `Inline web and SaaS control` | data exfiltration, shadow SaaS, AI usage, remote access context | Netskope SSE, CASB, SWG, ZTNA, DLP | browser traffic, SaaS, private apps, unmanaged upload paths |
| `Edge and WAAP` | WAF, API discovery, bot mitigation, L7 DDoS, edge enforcement | Akamai App and API Protector, CDN, bot defense | internet banking, checkout, mobile APIs, portals, webhooks |
| `Payment authentication` | cardholder verification, step-up, low-friction auth | EMV 3DS | card-not-present purchase journeys |
| `Payment tokenization` | PAN removal and constrained payment tokens | EMV tokenization, token vaults, network tokens | mobile, e-commerce, recurring, device-bound and merchant-bound payments |
| `Cryptography and terminal trust` | keys, HSM, PIN, secure hardware | PCI PTS HSM, PCI PTS POI | transaction keys, PIN flows, terminal-backed trust surfaces |

## Practical Interpretation

- `Purview` answers: what is sensitive, where is it, who touched it, how should it be retained, and how should it be investigated.
- `Netskope` answers: where sensitive data is moving right now, by which user, device, app, or GenAI path, and under which context.
- `Akamai` answers: what is internet-facing, what is under attack, and how to keep applications and APIs available and protected at the edge.

## Common Blind Spots

- Treating DLP only as an email problem while data leaves through drive uploads, browser sessions, chat, GenAI, and screenshots.
- Treating WAF as full API security without inventory, schema awareness, auth review, or webhook hardening.
- Treating fraud tooling as a substitute for identity hygiene, rate limiting, or bot mitigation.
- Treating tokenization as if it removes all data-governance obligations; tokens still carry business and linkage risk.
- Treating a compliance artifact as if it proves operational resilience under real attack or outage conditions.
