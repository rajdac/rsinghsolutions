# Media and assets

Expected size (owner, 17 Dec 2026): a few ebooks and media, up to 50 GB in total over the first six months.

| What | Folder | On GitHub? |
|---|---|---|
| Logo, icon and share image used by the site | apps/web/public/brand/ | Yes |
| Page photos and illustrations, ready for the web | apps/web/public/images/<page>/ | Yes |
| Sample pages of products | apps/web/public/previews/<ID>/ | Yes, samples only |
| Logo source files | assets/branding/ | Yes, if small |
| Design screenshots | assets/mockups/ | Yes, if small |
| Original photos | assets/private/images/ | No |
| Video originals and finished videos | assets/private/video/ | No |
| Audio | assets/private/audio/ | No |
| Social posts, adverts, brochures | assets/private/marketing/ | No |
| Ebooks, templates and the checklist | products/private/<ID>/ | No |

Rules

- Everything in apps/web/public/ can be opened by anyone once the site is live, even if no page links to it. Never put a full paid file there.
- Keep web images under about 300 KB, in WebP or AVIF, or SVG for logos. Keep the original in assets/private/images/.
- No video in Git. GitHub blocks files over 100 MB, and large files stay in the history after they are deleted.
- Use lowercase names with dashes, such as homepage-hero.webp. For versions use -v1, -v2, not "final".
- Use only media we own or have a licence for, and no customer faces or details without consent.
- The private folders exist only on this Mac, which had 33 GB free on 17 Dec 2026. Keep original videos and photos on an external drive and only current work here. Keep a second copy of the originals and of products/private/ somewhere else, such as a private cloud folder.

When the site is live, paid files go to private object storage (M5). Site images travel inside the web image. Videos and other large media go to object storage or a video host, not the web image or Git. Choose which when the first video is needed.
