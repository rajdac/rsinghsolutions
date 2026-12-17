# Products

Paid products (B01, B02, T01, T02) and the free F01 live in `products/private/<ID>/`. Git and Docker ignore that folder, because this repository is public.

What may be committed: this README and, from M3, `manifest.json` with each product's ID, version and SHA-256 checksum. Never commit download URLs.

Each product has a public description note in `docs/products/<ID>.md`, started from the template there.
