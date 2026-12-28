# FrameOS parametric cases

https://cases.frameos.net/

## Case 1

- Parametric design - change any dimension and regenerate
- Two part design where the lid screws to the body with heat set inserts
- Designed for vertical printing without supports
- Print in place kickstand
- USB cutout hole in the back
- Hole for hanging the frame on the wall
- Custom number of screws on any edge
- Custom cutouts on any side

### Waveshare 7.3" E Spectra 6 color

Features a kickstand. The case depth for electronics is 12mm.

![7in3e](./images/mark1/7in3e-model.png)

### Pimoroni 7.3" Spectra 6 color

The case depth for electronics is 12mm. There are two versions:

- `pimoroni.7in3.spectra.12mm.scad`: side buttons and a print in place kickstand
- `pimoroni.7in3.spectra.12mm.rear-buttons.scad`: buttons on the back, a removable kickstand and a USB pocket for a USB-C breakout board

### Waveshare 13.3" E Spectra 6 color

The case depth for electronics is 10mm.

![13in3e](./images/mark1/13in3e-upright.png)

## Developing locally

Install [Flox](https://flox.dev/), clone the repo, and activate the project environment:

```sh
flox activate
```

Open any of the `.scad` files directly from that shell, or run the build:

```sh
npm run build
```

## Visual regression snapshots

Render all `.scad` files from `cases/` at the tracked camera angles. The Flox environment uses OpenSCAD unstable/nightly, and the visual regression renderer uses full OpenSCAD rendering instead of preview rendering. By default this writes `4000x3000` PNGs for `iso-front`, `iso-back`, `top`, and `bottom`:

```sh
flox activate -- npm run render:visual
```

Check that the generated snapshots match git:

```sh
flox activate -- npm run test:visual
```

The snapshots are written to `visual-regressions/`. GitHub Actions runs the same check and fails when rendering changes any tracked PNG, deletes a stale PNG, or creates a new untracked PNG.

The tracked snapshots are rendered on x86-64 Linux, like in CI. Other platforms, such as macOS, draw edges slightly differently, so the check fails there even when nothing has changed. To update the snapshots from another platform, download the `visual-regressions` artifact from the failed GitHub Actions run, replace the contents of `visual-regressions/` with it, and commit.

## License

Everything in this repository, including the case designs, is available under the [MIT License](./LICENSE). You're free to use, modify, share and sell it.
