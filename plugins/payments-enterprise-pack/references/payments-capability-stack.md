# Payments Capability Stack

## Institution Archetypes

- `Acquirer or subacquirer`: owns merchant onboarding, transaction capture, authorization routing, settlement, receivables, dispute handling, and merchant support.
- `Issuer or digital bank`: owns card or account identity, account lifecycle, transaction authorization, customer channels, risk, and balances.
- `Gateway or orchestration layer`: sits between commerce channels and processors, exposing APIs, tokenization, checkout, retries, and webhooks.
- `Wallet or payment app`: owns customer identity, device binding, stored instruments, initiation, and customer experience.
- `Payment institution or initiator`: participates in Pix, Open Finance, account-to-account flows, and consent-driven initiation.
- `Merchant platform`: embeds payments into subscriptions, marketplaces, split settlements, recurring billing, and partner ecosystems.

## Capability Layers

| Layer | What it owns | Typical applications |
|---|---|---|
| `Channel and commerce` | checkout, app, portal, link de pagamento, onboarding journeys | mobile apps, web checkout, merchant portal, customer support portal |
| `Transaction orchestration` | auth, capture, retries, routing, recurring logic, webhooks | payment gateway, PSP APIs, webhook processors, routing services |
| `Trust and authentication` | 3DS, MFA, device trust, bot defense, account protection | identity platform, risk engines, authentication services |
| `Data and decisioning` | fraud signals, behavior, analytics, case management, data security | feature stores, BI, DLP, SIEM, data lake, investigation tools |
| `Money movement and finance` | settlement, reconciliation, ledger, receivables, chargebacks | ledger, reconciliation engine, dispute systems, finance ops tools |
| `Control and evidence` | policy, compliance, audit trail, retention, incident artifacts | Purview, ticketing, document stores, eDiscovery, GRC repositories |
| `Resilience and continuity` | DR, failover, observability, command, runbooks, backup | monitoring, incident command, backups, cloud control planes |
| `Partner ecosystem` | processors, cloud, KYC, anti-fraud, networks, SaaS, support vendors | external APIs, shared drives, contract repositories, partner portals |

## Applications Usually Protected

- `Customer channels`: app, internet banking, wallet, call-center tooling.
- `Merchant channels`: portal do lojista, checkout, recurring billing console, marketplace seller admin.
- `Public APIs`: auth APIs, payment APIs, Open Finance APIs, webhook endpoints, developer portal.
- `Operational systems`: case management, dispute tools, settlement files, ledgers, fraud review consoles.
- `Internal collaboration`: email, chat, document repositories, BI workspaces, executive reporting.
- `Engineering systems`: repos, CI/CD, secrets, cloud consoles, observability, infrastructure-as-code.

## Operating Behaviors Of A Mature Payments Company

- Treat the `transaction path`, `identity path`, and `recovery path` as separate critical systems.
- Minimize sensitive data early and avoid letting raw card or customer data circulate as normal business payload.
- Separate `internet exposure`, `data governance`, `fraud operations`, `platform reliability`, and `regulatory evidence`; no single team or tool safely replaces the others.
- Design for `partial failure`: processor degradation, issuer timeout, webhook lag, DDoS pressure, fraud-rule drift, partner outage, or settlement mismatch.
- Keep evidence continuously: access, rule changes, approvals, exports, chargeback decisions, and incident timelines must be reviewable after the fact.
