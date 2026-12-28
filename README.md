# Rittfeldt Apps – support and privacy pages

All apps' support and privacy pages in one repo, published with GitHub Pages as the user site
`https://rittfeldt.github.io/`. Each app has its own folder, so the URLs are the same as when
every app had its own repo:

| App | Support URL | Privacy Policy URL | Earns money with |
|---|---|---|---|
| Clearopatra | `https://rittfeldt.github.io/clearopatra/support.html` | `…/clearopatra/privacy.html` | AdMob (between games only, no rewards) – not yet released |
| Combo Comb | `https://rittfeldt.github.io/combo-comb/support.html` | `…/combo-comb/privacy.html` | AdMob + Remove Ads (one-time) |
| Flipole | `https://rittfeldt.github.io/flipole/support.html` | `…/flipole/privacy.html` | – |
| Great TV Remote | `https://rittfeldt.github.io/Great-TV-Remote/support.html` | `…/Great-TV-Remote/privacy.html` | Pro (one-time) – not yet released |
| Receptoteket | `https://rittfeldt.github.io/receptoteket/support.html` | `…/receptoteket/privacy.html` | Pro (one-time) (not yet released; recipe links under `receptoteket/r/`, universal links in `.well-known/`) |
| Ripple | `https://rittfeldt.github.io/Ripple/support.html` | `…/Ripple/privacy.html` | Pro (one-time) |
| Skyfable | `https://rittfeldt.github.io/skyfable/support.html` | `…/skyfable/privacy.html` | Pro (subscription + Lifetime) |
| swen won | `https://rittfeldt.github.io/swen-won/support.html` | `…/swen-won/privacy.html` | – (uses Private Cloud Compute for summaries) – not yet released |
| Worst Weather | `https://rittfeldt.github.io/worst-weather/support.html` | `…/worst-weather/privacy.html` | Pro (subscription + one-time) |

Folder names are case-sensitive on GitHub Pages (`Ripple`, `Great-TV-Remote`) – they must
match the URLs entered in App Store Connect exactly.

## Conventions

- Language: English.
- Folder name: lowercase, hyphenated app name (`flipole`, `worst-weather`).
- Contact: one shared address for all apps, `rittfeldtapps@icloud.com`.
- Files per app: `index.html`, `support.html`, `privacy.html`, `style.css` (the app's colors).
- The privacy policy describes what the app *actually* does – check the code for network calls,
  permissions, third-party SDKs and what is stored on device. Keep it consistent with the
  App Privacy answers in App Store Connect.
- The support FAQ is written from the app's real UI (where settings live, what buttons are called).
- Folders starting with `_` are not published (GitHub Pages' Jekyll skips them).

## What differs between apps

The base is `_template/`. Add the ready-made sections from `_snippets/` that apply:

| App has… | Privacy policy (`_snippets/privacy/`) | Support page (`_snippets/support/`) | Also |
|---|---|---|---|
| AdMob ads | `advertising-admob.html` | `ads.html` | ATT prompt + Google UMP consent in the app; larger App Privacy answers in App Store Connect |
| One-time purchase | `purchase-one-time.html` | `restore-purchases.html`, `refunds.html` | Restore Purchases button in the app |
| Subscription | `subscription.html` | `restore-purchases.html`, `subscriptions.html` | Terms of Use (EULA) + Privacy Policy links next to the purchase in the app, and Terms of Use in the App Store description |
| Location / weather | `location-weather.html` | – | |
| Widgets / App Group | `on-device-widgets.html` | – | |
| Local network | `local-network.html` | – | |
| Notifications / Live Activities | `notifications-local.html` | – | |

Snippets contain `{{…}}` placeholders to fill in. They're copied in, not included, so
each page stays plain HTML.

## New app

1. `cp -R _template <folder-name>` and fill in every `{{…}}` placeholder, adding snippets as above;
   adjust the colors in `<folder-name>/style.css`.
2. Add the app to `index.html` and the table above.
3. `./publish.sh` checks for leftover placeholders, commits and pushes.
4. Paste into App Store Connect:
   - Support URL: `https://rittfeldt.github.io/<folder-name>/support.html`
   - Privacy Policy URL: `https://rittfeldt.github.io/<folder-name>/privacy.html`
   - Marketing URL (optional): `https://rittfeldt.github.io/<folder-name>/`

## Moving from the old per-app repos

While an old repo (`rittfeldt/skyfable` etc.) still has GitHub Pages turned on, it takes
precedence over the folder with the same name here. Switching an app over:

1. Make sure the folder here is up to date.
2. Remove Pages from the old repo: `gh api -X DELETE repos/rittfeldt/<repo>/pages`.
   "Unpublish site" in the repo's settings is not enough – it stops the old site, but the path
   stays reserved and gives 404 instead of this repo's folder.
3. Rebuild this site: `gh api -X POST repos/rittfeldt/rittfeldt.github.io/pages/builds`.
4. After a minute or two, check that `index.html`, `support.html`, `privacy.html` and `style.css`
   under `https://rittfeldt.github.io/<folder>/` all respond and show the new content (pages
   are cached for up to 10 minutes). Then archive the old repo.

No changes are needed in App Store Connect for apps that use these `rittfeldt.github.io` URLs.

Some apps were entered in App Store Connect with a GitHub file link instead, like
`https://github.com/rittfeldt/Ripple/blob/main/privacy.html`. Those links point at the old repo
itself, so keep that repo (archiving is fine – archived repos can still be read) until App
Store Connect has the `rittfeldt.github.io` URLs. Both the Support URL and the Privacy Policy URL
can only be changed with the app's next version (still the case for Ripple).

All apps are moved. Keep the old `Ripple` and `Great-TV-Remote` repos (archived is fine) until
the App Store versions with the `rittfeldt.github.io` URLs are released – the current versions
still link to GitHub file URLs in those repos.
