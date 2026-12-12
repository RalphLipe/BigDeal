# Big Deal in the browser

`index.html` + `bigdeal.js` are a complete, static web app: Big Deal compiled to
WebAssembly, running entirely in the user's browser. No server, no cost, works on
GitHub Pages (or any static host).

## Deploying to GitHub Pages

Copy these two files into your Pages site, e.g. into a `bigdeal/` folder:

    web/index.html  ->  <your-site>/bigdeal/index.html
    web/bigdeal.js  ->  <your-site>/bigdeal/bigdeal.js

Commit and push; the page is then at `https://<your-site>/bigdeal/`.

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
- To test locally: `python3 -m http.server --directory web` and open http://localhost:8000.
