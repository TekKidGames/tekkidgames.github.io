# MobiGames Website

Static studio and game websites for `tekkid.com`, inspired by the way Guru separates its studio-wide information from individual game pages.

## Site structure

```text
/
├── index.html
├── privacy-policy.html          # MobiGames-wide privacy policy
├── terms-of-service.html         # MobiGames-wide terms
├── ad-partners.html              # Partner directory (keep in sync with active SDKs)
├── sitemap.xml
├── robots.txt
├── assets/style.css
├── solitaire/                    # Deploy as solitaire.tekkid.com
├── blast-puzzle/                 # Deploy as blast-puzzle.tekkid.com
└── vi/                           # Vietnamese pages
```

Each game has its own landing page and English privacy and terms pages. Vietnamese translations are under `vi/` and `vi/<game>/`. A game privacy page is a **supplement** to the universal policy: the universal page describes shared practices and rights; game pages identify only game-specific details. Keep the two consistent.

## Policy maintenance requirements

- The publisher name is **MobiGames** throughout the site.
- Only state data collection, features, SDKs, retention periods, legal bases, and opt-out controls that match the live app and its current release.
- The app-store privacy/data-safety disclosures must match the app's actual SDKs and behavior.
- Keep `ad-partners.html` limited to partners actually integrated in at least one current game, and indicate which games/releases use each partner.
- Review both English and Vietnamese versions whenever policy content changes.
- The policy text is a working template, not legal advice. Have it reviewed for the jurisdictions where each game is offered.

## Domains and routes

| Site | Domain | Main pages |
|---|---|---|
| Studio | `tekkid.com` | `/`, `/privacy-policy.html`, `/terms-of-service.html`, `/ad-partners.html` |
| Solitaire | `solitaire.tekkid.com` | `/`, `/privacy-policy.html`, `/terms-of-service.html` |
| Blast Puzzle | `blast-puzzle.tekkid.com` | `/`, `/privacy-policy.html`, `/terms-of-service.html` |

The repository's `solitaire/` and `blast-puzzle/` directories represent the contents to publish at each game subdomain's document root. Configure the host/build so each subdomain serves its corresponding directory as `/`; do not assume a DNS CNAME alone rewrites `/solitaire/` into the subdomain root.

## Deployment

### GitHub Pages

GitHub Pages supports one custom domain per Pages site. For the studio plus separate game subdomains, use a separate Pages site/repository per domain, or use Cloudflare Pages for a single project with multiple custom domains and explicit routing/build setup.

For the studio repository:

1. Push the root site to the GitHub repository and enable Pages from the deployment branch or a GitHub Actions workflow.
2. Set the Pages custom domain to `tekkid.com`.
3. Add the GitHub Pages apex A records shown in GitHub's documentation/settings and a `www` CNAME to the Pages hostname.
4. Publish each game's directory as the root of a separate Pages site/repository, set its custom domain, and follow GitHub's DNS instructions for that site.
5. Enable HTTPS after DNS validation completes.

Do not point multiple game hostnames at one GitHub Pages site and expect it to serve different subdirectory roots; DNS does not perform that path mapping.

### Cloudflare Pages

1. Connect the repository in **Workers & Pages → Create application → Pages → Connect to Git**.
2. For the studio project, use no framework/build command and publish the repository root.
3. Add `tekkid.com` as a custom domain and let Cloudflare configure DNS (or follow its instructions if DNS is managed elsewhere).
4. To host each game on its own subdomain, either create a Pages project for each game with its game directory as the project root/build output, or configure explicit routing that serves the correct directory for each hostname.
5. Add `solitaire.tekkid.com` and `blast-puzzle.tekkid.com` as custom domains on the corresponding projects. Confirm TLS/HTTPS is active.

Cloudflare Pages does not automatically map a hostname to a same-named folder just because that hostname is added as a custom domain. Configure separate projects or hostname-aware routing.

## Sitemap

`sitemap.xml` lists the public studio and game pages on their intended canonical domains. Update it whenever a game, locale, or public page is added or removed. The subdomain projects should also expose the sitemap entries relevant to their hostname if search-engine tooling requires per-host sitemaps.

## Contact

- Support: `support@tekkid.com`
- Privacy requests: `privacy@tekkid.com`
