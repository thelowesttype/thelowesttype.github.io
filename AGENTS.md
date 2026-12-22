# Local checks and preview

Run `make check`, `make build` and `make serve` from the repository root.
These targets run the local Linux Zola 0.22.1 binary in Docker. Set
`ZOLA_BIN` to the absolute path of the executable if it is outside the
default Snap location. Use the real binary, not the Snap launcher.
The preview listens on http://127.0.0.1:1111/. The offline check skips
external links. The build writes to `public/` and caches generated images
in `static/processed_images/`. Both directories are ignored by Git.

# Image handling

- Keep original files available. Zola generates display sizes during the
  normal build. The homepage reads the portrait sequence and inline Markdown
  tagline from `content/_index.md`. Keep the `hero-name` class on the name
  in the bio. Hovering the name or portrait bolds both About links and
  animates the header link when motion is enabled. The tagline uses the
  theme accent and wraps on narrow screens.
- Use `{{ article_image(file="figure.png", alt="…") }}` for a local figure
  or pass a root-relative path for a static image. The default converts
  RGB and RGBA diagrams to full-resolution lossless WebP. Add
  `original=true` for animated GIFs, grayscale images or small JPEGs.
  Use `max_width=1600` for large photos to supply 800 and 1600 pixel versions.
  Set `eager=true` for the first visible figure. Preserve links to originals
  when readers need to inspect fine detail.
- About popups load when the slider is within five points of their start.
  Their animated WebPs are checked in alongside the source GIFs because
  still-image resizing strips animation. When updating one, preserve frame
  durations, looping and transparency. The current encodes use Pillow 12.1.1
  with Lanczos resizing, WebP method 5 and quality 86. Widths are 600 for
  `me`, 560 for `cop_police` and native for the two driving clips.
  `drones_text` and `lidar_points_me` use quality 84 at 540 and 512 pixels.
  Check the slider at desktop and phone widths after updating assets.
