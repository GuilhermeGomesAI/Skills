# Payments Safety

- Never call a company compliant with PCI DSS, Banco Central, Pix, or Open Finance requirements without direct evidence.
- Never recommend storing PAN, full card artifacts, raw credentials, or key material where tokenization, vaulting, segmentation, or minimization would remove that need.
- Distinguish fraud, chargeback, security, privacy, and compliance. They overlap, but they are not the same control surface.
- Treat availability loss on a payment path as a customer, revenue, and control event at the same time.
- Separate internet-facing controls such as WAAP, DDoS, bot defense, and API security from data-governance controls such as DLP, retention, and eDiscovery.
- Mark legal, compliance, security, or executive review whenever the recommendation would change live payment flows, cryptography, partner onboarding, or customer-visible handling of funds and data.
