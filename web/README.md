# Big Deal in the browser

Big Deal compiled to WebAssembly, running entirely in the user's browser. No server,
no cost: it works on GitHub Pages or any static host.

## Files

| File             | What it is |
|------------------|------------|
| `bigdeal.js`     | Big Deal itself, compiled to WebAssembly (the .wasm is embedded). Built by `build.sh`. |
| `bigdeal-web.js` | Page logic: format checkboxes, running Big Deal, zipping and downloading the output. |
| `bigdeal.html`   | A stand-alone page with just the dealing form. Works opened straight from disk. |
| `build.sh`       | Rebuilds `bigdeal.js` from the C sources. |
| `package.sh`     | Builds `Binaries/bigdeal-web.zip`, the offline download. |
| `zip-readme.txt` | The `README.txt` that goes inside the zip. |

`bigdeal-web.js` is shared. Any page can use it by containing elements with the ids
`f` (the form), `count`, `first`, `formats` (an empty container), `name`,
`go` (the submit button) and `status` (plus, optionally, a `remember` checkbox), then loading the two scripts at the end of `<body>`:

    <script src="bigdeal.js"></script>
    <script src="bigdeal-web.js"></script>

## Offline download

`Binaries/bigdeal-web.zip` unzips to a `BigDeal/` folder. Users double-click
`bigdeal.html` and it runs in their browser from disk, with no server and no internet.
Rebuild the zip after changing any of the web files:

    web/package.sh

## Hosting

To put the plain page on a static host, copy `bigdeal.html`, `bigdeal.js` and
`bigdeal-web.js` into a folder there (rename `bigdeal.html` to `index.html` if you
want it served as the folder's default page).

The BigDealBridge.com page (`bigdealbridge-website/dealtournament/index.html`) has its own
site-styled HTML but uses these same two scripts. After changing either of them here,
copy them into `bigdealbridge-website/dealtournament/`.

## Rebuilding bigdeal.js

Only needed when the C sources change. Requires Emscripten
(`brew install emscripten`), then:

    web/build.sh

## Notes

- This is the safe `bigdeal` build (max 100 boards, no entropy overrides), not `bigdealx`.
- Randomness: Emscripten's `/dev/urandom` is the browser's `crypto.getRandomValues()`,
  so `os_collect()` in `unix.c` gathers its 320 bits unchanged. If Big Deal ever
  falls back to asking for keyboard input, the page aborts rather than dealing.
- Several formats are delivered as one `.zip`; a single format downloads directly.
- To test locally, open `web/bigdeal.html` directly in a browser.
