# ANM2 animation documents

The game stores animations as XML documents inside the ARCH000 containers. This
file records the schema observed in the shipped archives and what
`isaec::data::parse_anm2` does with it. It is authoritative for the parser's
behaviour; addresses are not involved, so no evidence IDs appear here.

## Where the documents live

All containers under `resources/packed` that decode today carry ANM2 payloads.
Measured 2026-11-23 with the archive reader and the parser (entry count in
parentheses):

| Archive | ANM2 documents | Parsed | Root+layer frames |
|---|---|---|---|
| `repentance.a` (4180) | 833 | 833 | 88147 |
| `afterbirthp.a` (10367) | 2249 | 2249 | 193801 |
| `afterbirth.a` (2647) | 1022 | 1022 | 63549 |

The three archives decode 1533, 3472 and 1102 entries respectively through the
mode 0x02 arms described in [arch000-format.md](arch000-format.md). Documents
are recognised by a leading `<AnimatedActor` within the first 64 bytes; every
such payload parsed, so the parser has no observed document it cannot read.

## Schema

```xml
<AnimatedActor>
  <Info CreatedBy="..." CreatedOn="..." Fps="30" Version="2" />
  <Content>
    <Spritesheets><Spritesheet Id="0" Path="fist_tears.png" /></Spritesheets>
    <Layers><Layer Id="0" Name="body" SpritesheetId="0" /></Layers>
    <Nulls><Null Id="0" Name="root" Show="true" /></Nulls>
    <Events><Event Id="0" Name="attack" /></Events>
  </Content>
  <Animations DefaultAnimation="RegularTear1">
    <Animation Name="RegularTear1" FrameNum="15" Loop="false">
      <RootAnimation><Frame ... /></RootAnimation>
      <LayerAnimations>
        <LayerAnimation LayerId="0" Visible="true"><Frame ... /></LayerAnimation>
      </LayerAnimations>
      <NullAnimations>
        <NullAnimation NullId="0">...</NullAnimation>
      </NullAnimations>
      <Triggers><Trigger EventId="0" AtFrame="2" /></Triggers>
    </Animation>
  </Animations>
</AnimatedActor>
```

Frame attributes read by the parser: `XPosition`, `YPosition`, `XPivot`,
`YPivot`, `XCrop`, `YCrop`, `Width`, `Height`, `Delay`, `XScale`, `YScale`,
`Rotation`, `RedTint`, `GreenTint`, `BlueTint`, `AlphaTint`, `RedOffset`,
`GreenOffset`, `BlueOffset`, `Visible`, `Interpolated`. Missing attributes take
the defaults in `include/isaec/data/anm2.hpp`: zero position/crop/pivot,
scale 100, tint 255, delay 1, visible true, interpolated false. Scales are
percentages, not fractions.

`Info@Fps` is parsed and kept as `Anm2::fps`, but the shipped game never reads
it: the parser has no `Info` element and no `Fps` attribute name, and the frame
cursor advances by a literal 1.0 per update tick. `Delay` is therefore counted
in **update ticks**, not in an FPS-derived second. See
[binding-surface-findings.md §27](binding-surface-findings.md) and issue
[#138](https://github.com/caos-obliquo/tboi-recomp/issues/138).

## What the parser tolerates, and why

Shipped documents are not clean, and rejecting them would lose assets that do
render:

- **Blank placeholder animations.** `<Animation Name="" FrameNum="0">` occurs in
  the corpus. They are kept in `animations` but never resolved: `find("")`
  returns `nullptr`.
- **`FrameNum="0"` on named animations.** Present in the shipped data; only a
  negative `FrameNum` is an error.
- **Dangling ids.** Some documents reference layers that they do not define
  (for example, `HeadDown` referencing layer 6 in older archives carried into a
  newer container). The reference is counted in `Anm2::dangling_references`;
  the animation is kept and a renderer skips the unknown track.

Structural damage is still fatal: unquoted or unterminated attributes, an
unterminated comment or declaration, a `<Frame>` outside any timeline, a
`<LayerAnimation>` outside `<Animation>`, a document without
`<AnimatedActor>`, or one without any `<Animation>`. The error names the
construct.

XML comments, `<?xml ...?>`, and `<!...>` declarations are skipped; the five
standard entities (`&amp; &lt; &gt; &quot; &apos;`) are decoded in attribute
values.

## Playback and drawing

`isaec::engine::AnimationPlayer` advances a parsed document. `update_ticks(n)`
advances exactly `n` game update ticks, which is the shipped rule: the frame
cursor adds a fixed 1.0 per update and never consults `Info@Fps`. The
`update(seconds)` overload is a convenience that converts at
`kGameTicksPerSecond = 60` and carries the fractional remainder; the 60 Hz rate
itself is an assumption, not a runtime measurement. A layer or null timeline is
sampled by walking its keys and subtracting each `Delay` (minimum 1) until the
current frame falls inside a key; past the last key the last key is held. A key
marked `Interpolated` is blended toward its successor across **its own**
`Delay`, so a key with `Delay="8"` and the next at `x=50` reads `x=25` four
frames in. Crop, size, `Delay` and visibility are never blended, and a
`Delay="1"` key only ever samples at fraction 0, so it shows no blend. Root and
track transforms compose by addition for position and rotation,
per-mille-style multiplication for the percent scales, per-channel
multiplication for tint, and `visible` is the AND of root, track and the null's
`Show`. A non-looping animation clamps at `FrameNum` and reports `finished()`; a
looping one wraps at `FrameNum`.

Triggers are stable-sorted by `AtFrame`, delivered once when playback crosses
that frame, and drained with `take_triggers`. A looping animation re-arms its
triggers on each wrap, including when a single update spans several whole loops.

`DrawCall` carries rotation (degrees, clockwise), a pivot in source texels, and
an RGB tint. `SdlRenderer` applies them through `SDL_RenderCopyExF` and
`SDL_SetTextureColorMod`; the pivot is the destination of `x`/`y`.

## Runner

```sh
isaec_window anm2 <archive.a> <anm2-entry> <png-entry> [animation|-] \
  [frames] [width] [height] [sheet-archive.a]
```

`-` selects `DefaultAnimation`; `frames 0` runs until the window closes. The
optional last argument reads the PNG from another archive when the document's
sheet is not in the same container.

Measured on a user-owned install (2026-11-24), 90 fixed-budget frames under
`xvfb-run`:

| field | value |
|---|---|
| document | `repentance.a` entry 20, `Idle`, fps 30, `FrameNum` 8, loop, 1 layer |
| sheet | `afterbirthp.a` entry 7205, `resources/gfx/eraser_tears.png` |
| frames / draws / presented | 90 / 90 / 90 |
| animation frame | 1 (one frame per update tick, 90 render frames ≈ 1.5 s) |
| triggers | 0 |

## What this does not establish

- **Interpolation semantics are oracle-derived, not captured.** The blend rule
  (current key toward the next across the current key's `Delay`) agrees across
  Wofsauge's ANM2 documentation, HHHFFei's `IsaacAnimation2Gif` notes and
  `anm2ed`, and the player implements it; no runtime capture of `isaac-ng.exe`
  confirms the shipped blend. Easing strings (`EaseIn`/`EaseOut`/`EaseInOut`)
  are an editor-era extension and are treated as non-interpolated.
- **The update tick rate is not runtime-verified.** Static analysis proves the
  shipped game ignores `Info@Fps` and advances one frame per `Animation::Update`
  call (#138), but it cannot say how many calls occur per wall-clock second. The
  engine's 60 Hz conversion is an assumption. A user-supplied
  `Sprite:GetFrame()` trace is the named probe that would close this.
- **Sheet lookup is by basename only.** `repentance.a` resolves 0 of 4180 entry
  names, so a path cannot be turned into an entry index there. The runner
  matches the PNG's basename against `Spritesheet@Path` and needs a second
  archive for this install: no document in `repentance.a` has a sheet entry that
  the container can decode in place.
- **Compositing is engine-defined, not the game's renderer.** `engine::Framebuffer`
  composites layers into an RGBA8 target with source-over, multiplicative tint,
  alpha, nearest scaling, pivot at the destination point, clockwise rotation and
  clipping; the runner then uploads that target once per frame (#139). Bilinear
  filtering, palettes, shaders and GPU-specific rounding remain unmodelled, so
  this is a defined compositor rather than pixel parity with the game.
- **Archive open was slow on large containers.** A per-character copy took
  ~37 s on the 633 MB container; it is now one sized read (155.8 ms for
  `repentance.a`, 293.4 ms for `afterbirthp.a`), see issue #130 and
  [HANDOFF.md §36](HANDOFF.md).

## Provenance

No game bytes are committed. Fixtures in `tests/test_anm2.cpp` are synthetic and
written for this test; the corpus numbers above are reproduced by running the
suite with `ISAEC_TBOI_ARCHIVE` pointing at an archive from a user-owned install.
