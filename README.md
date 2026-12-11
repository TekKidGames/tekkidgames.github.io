# Tekkid Games - Website Structure & Deployment Guide

## Project Overview

This repository contains the website structure for tekkid.com, modeled after gurugame.ai and solitaire.gurugame.ai. The site features:

- **Main domain**: tekkid.com (universal policies and game hub)
- **Game subdomains**: solitaire.tekkid.com, blast-puzzle.tekkid.com
- **Language support**: English (default) and Vietnamese (vi/)
- **Universal policies**: Privacy Policy and Terms of Service applicable across all games
- **Game-specific policies**: Dedicated privacy and terms pages for each game

## Directory Structure

```
tekkidgames.github.io/
├── index.html                          # Main hub (tekkid.com)
├── privacy-policy.html                 # Universal Privacy Policy (EN)
├── terms-of-service.html               # Universal Terms of Service (EN)
├── ad-partners.html                    # Ad & Analytics Partners (EN)
├── assets/
│   └── style.css                       # Shared stylesheet
├── .nojekyll                           # GitHub Pages flag
├── solitaire/                          # solitaire.tekkid.com
│   ├── index.html                      # Game landing page
│   ├── privacy-policy.html             # Game-specific Privacy Policy (EN)
│   └── terms-of-service.html           # Game-specific Terms of Service (EN)
├── blast-puzzle/                       # blast-puzzle.tekkid.com
│   ├── index.html                      # Game landing page
│   ├── privacy-policy.html             # Game-specific Privacy Policy (EN)
│   └── terms-of-service.html           # Game-specific Terms of Service (EN)
└── vi/                                 # Vietnamese language versions
    ├── privacy-policy.html             # Universal Privacy Policy (VI)
    ├── terms-of-service.html           # Universal Terms of Service (VI)
    ├── solitaire/                      # solitaire.tekkid.com (VI)
    │   ├── privacy-policy.html
    │   └── terms-of-service.html
    └── blast-puzzle/                   # blast-puzzle.tekkid.com (VI)
        ├── privacy-policy.html
        └── terms-of-service.html
```

## Available Games

| Game | Subdomain | Package ID |
|------|-----------|------------|
| Solitaire | solitaire.tekkid.com | N/A (web game) |
| Blast Puzzle | blast-puzzle.tekkid.com | com.mobigames.blast |

## Deployment Options

### Option 1: GitHub Pages

**Prerequisites**: GitHub account, domain tekkid.com

1. Create repository `tekkidgames.github.io`
2. Push all files to `main` branch
3. Enable GitHub Pages in Settings → Pages → Source: `main` branch `/ (root)`
4. Add custom domain `tekkid.com` in GitHub Pages settings
5. Configure DNS at your domain provider:

   **For root domain (tekkid.com)**:
   ```text
   A    @    185.199.108.153
   A    @    185.199.109.153
   A    @    185.199.110.153
   A    @    185.199.111.153
   ```

   **For subdomains (solitaire.tekkid.com, blast-puzzle.tekkid.com)**:
   ```text
   CNAME    solitaire    tekkidgames.github.io
   CNAME    blast-puzzle    tekkidgames.github.io
   ```

### Option 2: Cloudflare Pages

**Prerequisites**: Cloudflare account, domain tekkid.com

1. Connect GitHub repository to Cloudflare Pages
2. Add custom domain `tekkid.com` in Cloudflare dashboard
3. Add subdomains `solitaire.tekkid.com` and `blast-puzzle.tekkid.com`
4. Cloudflare will auto-configure DNS and SSL

## File Descriptions

### Root-Level Files

| File | Description |
|------|-------------|
| `index.html` | Main hub listing all games, links to universal policies, and developer contact |
| `privacy-policy.html` | Comprehensive privacy policy covering all games and data practices |
| `terms-of-service.html` | Universal terms covering eligibility, IAP, ads, IP, privacy, disclaimer |
| `ad-partners.html` | Directory of third-party advertising and analytics partners |
| `assets/style.css` | Shared stylesheet with cards, tables, language switcher, responsive design |

### Game Subdirectories

Each game directory (`solitaire/`, `blast-puzzle/`) contains:

| File | Description |
|------|-------------|
| `index.html` | Game landing page with description and contact email |
| `privacy-policy.html` | Game-specific privacy policy (references game features, data collection) |
| `terms-of-service.html` | Game-specific terms of service (age requirement, license, IAP, ads, IP) |

### Vietnamese Subdirectories

Each game directory under `vi/` contains the same files translated to Vietnamese, with language switcher pills linking to English versions.

## Key Features

- **Responsive design**: Works on mobile and desktop
- **Language switcher**: Toggle between English and Vietnamese on every page
- **Universal + game-specific policies**: Root-level policies for cross-game coverage, plus dedicated game pages
- **Contact emails**: `support@tekkid.com` for general support, `privacy@tekkid.com` for privacy requests
- **Ad partners directory**: Lists third-party SDKs and their privacy policies
- **TOC (Table of Contents)**: On policy pages for easy navigation
- **Data retention**: 14 months of inactivity triggers data deletion

## Development Notes

- All internal links use relative paths for portability across domains
- Stylesheet: `../assets/style.css` from subdomain directories, `./assets/style.css` from root
- Language links use `../` to navigate between root and `/vi/` paths
- Game-specific policies reference universal policies for cross-referencing

## Deployment Checklist

- [ ] Purchase domain `tekkid.com`
- [ ] Choose deployment platform (GitHub Pages or Cloudflare Pages)
- [ ] Push all files to repository
- [ ] Configure custom domain in platform settings
- [ ] Add DNS records at domain provider
- [ ] Wait for DNS propagation (15-60 minutes)
- [ ] Verify HTTPS/SSL is active
- [ ] Test all subdomains work correctly
- [ ] Test Vietnamese language versions
- [ ] Test all links and navigation
- [ ] Set up email forwarding for `support@tekkid.com` and `privacy@tekkid.com`

## License

This project is open source and available for modification. The design is inspired by gurugame.ai/solitaire.gurugame.ai structure.

## Contact

- Developer: Tekkid Games
- Support: support@tekkid.com
- Privacy: privacy@tekkid.com