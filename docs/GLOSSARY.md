# Glossary

Short shared words for this project. Use them in code, tests, commits and chats so both assistants stay brief and precise. Add a term when a long description keeps repeating.

| Term | Meaning |
|---|---|
| Lead | A saved enquiry from the site (name, contact, need). Stored in the app database before n8n is told. |
| Freebie | The free F01 checklist request. Separate from marketing consent. |
| Catalog | The list of products B01, B02, T01, T02 shown in the store. |
| Order | A buyer's request to buy items, with server-set prices and a status. |
| Payment step | The server interface that confirms payment: test version in M5, Razorpay in P1. |
| Entitlement (grant) | Permission for one buyer to download one product version. Created only after a verified payment, never twice. |
| Download link | An expiring, signed link to a private file, tied to one entitlement. |
| Fulfilment | Worker job that creates entitlements, sends the receipt and links. |
| Digest | The exact ID of a built image. Staging and live run the same digest. |
| Reference ID | The request ID shown on an error page and in server logs. |
| Seam | A public boundary where a test checks behaviour (a page, an API route, a feature function), not internals. |
| Simulation | A clearly labelled demo with fake data. Never touches live systems. |
