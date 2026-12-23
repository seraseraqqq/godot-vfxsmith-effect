# Godot 4 Pixel Art VFX Player (`VfxSmithEffect`)

Lightweight MIT-licensed **Godot 4.x** addon (`addons/vfxsmith/`) and four ready-to-instance 2D pixel art VFX demo scenes built on `AnimatedSprite2D`:

- **Exact weapon/ground pivot placement**: `offset` aligns frame pixels directly to `global_position`.
- **Crisp nearest-neighbor pixels**: `texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST`.
- **Impact-frame `signal beat(index: int)`**: Drive melee hit-stop, damage ticks, and camera shake from deterministic impact frame indices instead of fragile `Timer` delays (frame-0 beats automatically defer via `call_deferred()` so callers can connect right after `add_child()`).
- **1-line directional mirroring**: Set `fx.facing = -1.0` (or pass `facing_dir` to `VfxSmithEffect.spawn()`) to flip right-authored slashes and projectiles cleanly.
- **Auto-cleanup**: Non-looping bursts call `queue_free()` on `animation_finished`; looping effects play continuously.

## Quick Usage

```gdscript
const SwordSlashScene := preload("res://examples/sword_slash/sword_slash.tscn")

func spawn_slash(hit_pos: Vector2, facing_dir: float) -> void:
	var fx := SwordSlashScene.instantiate()
	add_child(fx)
	fx.global_position = hit_pos
	fx.facing = facing_dir
	fx.beat.connect(func(_beat_idx: int):
		apply_hitstop(0.07)
		deal_melee_damage()
	)
```

## Separated Base Color + Additive Emission Glow in Godot 4

Global `WorldEnvironment` bloom often smears dark smoke and pixel outlines. For selective 2D glow, render `<effect>_base.png` with normal alpha blending and child-instance `<effect>_emission.png` using a `CanvasItemMaterial` with `blend_mode = BLEND_MODE_ADD`.

- Full step-by-step setup: **[Godot 4 Pixel Art VFX & Emission Guide](https://vfxsmith.com/guides/godot-pixel-vfx/)**
- Combat hit-stop timing table: **[Hitstop, Impact Frames & 2D Combat Feel](https://vfxsmith.com/guides/hitstop-frame-hold/)**

## Free Browser Sprite Sheet Utilities & 245 MIT Presets

- **[245 Free MIT Pixel Art VFX Library](https://vfxsmith.com/effects/?tier=free)** — preview at 60 FPS, shift palettes in-browser, and export native Godot 4 `.tscn` packs
- **[GIF to Sprite Sheet Converter](https://vfxsmith.com/tools/gif-to-sprite-sheet/)** — unpack animated GIFs into transparent RGBA PNG grids + JSON locally in your browser
- **[Sprite Sheet Animator & Loop Seam Tester](https://vfxsmith.com/tools/sprite-sheet-previewer/)** — scrub frames, check Frame 0 loop seams, and overlay a 38 px character scale box
- **[Pixel Emission & Bloom Mask Generator](https://vfxsmith.com/tools/pixel-emission-map-generator/)** — split any pixel art PNG sheet into `_base.png` and `_emission.png`

## License

MIT License. Bundled example effects build on Patch's MIT-licensed [pixelfx](https://github.com/patch-gg/pixelfx) procedural runtime — preserve [`LICENSE`](LICENSE) and [`NOTICE.md`](NOTICE.md) in distributions.
