# Products

Paid products (B01, B02, T01, T02) and the free F01 live in `products/private/<ID>/`. Git and Docker ignore that folder, because this repository is public.

What may be committed: this README and, from M3, `manifest.json` with each product's ID, version and SHA-256 checksum. Never commit download URLs.

Draft formats (owner, 17 Dec 2026): B01, B02 and F01 are PDFs. T01 and T02 are ZIPs with the n8n workflow file, a setup guide and sample data.

Each product has a public description note in `docs/products/<ID>.md`, started from the template there.
