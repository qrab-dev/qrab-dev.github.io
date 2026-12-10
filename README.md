# qrab.dev

The website of [qrab](https://github.com/qrab-dev/qrab), served at
<https://qrab.dev> by GitHub Pages. It is one static page with no build step:

| Path | What it is |
| --- | --- |
| `docs/index.html` | The page, with its CSS and the logo inline: no JavaScript, web fonts or third-party requests |
| `docs/favicon.svg` | A copy of qrab's `docs/logo/qrab-favicon.svg` |
| `docs/CNAME` | The custom domain, `qrab.dev` |
| `docs/.nojekyll` | Tells Pages to serve the files as they are, without Jekyll |
| `check.sh` | The checks below |

Pages publishes only `docs/` (a branch deploy can serve the root or `docs/`,
nothing else), so this README, the licences and the check script are not
served. The page and favicon together are about 7 KB, under 3 KB
compressed.

## Publishing

The repository is `qrab-dev/qrab-dev.github.io`, the organization's Pages
site. In its **Settings → Pages**, the source is **Deploy from a branch**,
branch `main`, folder `/docs`, custom domain `qrab.dev`, and **Enforce
HTTPS** is on. A push to `main` is live within a minute or two.

`qrab.dev` is a verified domain of the `qrab-dev` organization
(**Organization settings → Pages**), which keeps other GitHub accounts from
claiming it. Its DNS records for the site are:

| Name | Type | Value |
| --- | --- | --- |
| `qrab.dev` | A | `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` |
| `qrab.dev` | AAAA | `2606:50c0:8000::153`, `2606:50c0:8001::153`, `2606:50c0:8002::153`, `2606:50c0:8003::153` |
| `www.qrab.dev` | CNAME | `qrab-dev.github.io` |
| `_github-pages-challenge-qrab-dev.qrab.dev` | TXT | the value GitHub shows when verifying the domain; keep it |

At a DNS provider that proxies traffic, such as Cloudflare, these records
are DNS only, so that GitHub can obtain and renew the certificate. The
domain's mail records are separate and unaffected.

The page carries its own Content Security Policy in a `<meta>` tag, which
allows nothing but its inline styles and same-origin images, so it does not
depend on the host's headers. To move to another static host, serve the
contents of `docs/` from the root of `https://qrab.dev/`.

## Changing the page

Edit `docs/index.html` directly, keep it self-contained, preview it with
`python3 -m http.server --directory docs 8000`, and run:

```sh
git clone --depth 1 https://github.com/qrab-dev/qrab.git /tmp/qrab
bash check.sh /tmp/qrab
```

It fails if the page and favicon exceed 12 KiB, if the page loads a script
or anything from another origin, if a `#fragment` link names no element, if
`CNAME` is not `qrab.dev`, or if a link into `github.com/qrab-dev/qrab`'s
`main` names a file that is not in the given checkout of that branch.
Without a checkout it skips the last check.

The text follows the top of qrab's README. Features that are not yet in
qrab's `main` branch are marked **Coming later**; drop the mark when they
land.
Logo use follows qrab's `docs/logo/README.md`: the wordmark takes the page's
text color, which is the ink or white variant of the lockup.

## Licences

As in qrab, code (the check script, and the page's HTML and CSS) is licensed
under the [Apache License 2.0](LICENSE) and documentation (the page's text)
under [CC-BY-4.0](LICENSE-docs). The logo is qrab's, from its `docs/logo/`,
and is used as that directory's README describes.
