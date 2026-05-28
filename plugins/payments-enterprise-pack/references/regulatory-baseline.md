# Regulatory Baseline For Payments

## Key Reference Points

- `PCI DSS`: payment-card data security baseline for environments that store, process, or transmit account data.
- `PCI PTS HSM and POI`: hardware and point-of-interaction control families around keys, terminals, and secure cryptographic boundaries.
- `Banco Central do Brasil - Resolução BCB 538 de 18 de dezembro de 2025`: expands cyber and cloud-control expectations for payment institutions.
- `Pix security manuals and RSFN communication rules`: push for environment isolation, authentication discipline, certificates, and operational rigor around Pix and financial network communication.
- `Open Finance`: requires secure APIs, customer consent handling, and regulated participation for payment initiation and data sharing.

## Themes That Recur Across Regulated Payments

- `Strong administrative access`: MFA, privileged access discipline, and auditability.
- `Segregation and isolation`: internet-facing, Pix, STR, and critical environments cannot be treated as flat infrastructure.
- `Third-party discipline`: cloud, processors, KYC, anti-fraud, support vendors, and shared-service providers must be risk-assessed and monitored.
- `Testing and evidence`: penetration tests, recovery tests, access reviews, key and certificate controls, and documented governance matter as evidence, not as intentions.
- `API and integration control`: secure interfaces, consent handling, rate control, certificate validation, and reviewable integration boundaries.

## Questions To Ask Before Claiming Readiness

1. What exact payment rails and regulated roles are in scope?
2. Where does sensitive data cross trust boundaries?
3. Which controls are evidenced today versus assumed?
4. Which systems depend on third parties, and what is the fallback path?
5. Which gaps would matter most under an audit, a fraud event, or a production outage?
