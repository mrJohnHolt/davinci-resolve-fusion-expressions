# DaVinci Resolve & Fusion — Lua Graphics Library

A consolidated library of Lua macros, expressions, templates, and scripts for DaVinci Resolve Fusion.

Originally documented on [Another DaVinci Resolve Blog](https://another-davinci-resolve-blog.blogspot.com/2021/03/davinci-resolve-expressions.html) by [@mrJohnHolt](https://github.com/mrJohnHolt).

> **Tip:** Place a Text node in your comp and paste any expression into the Styled Text expression input to see the output in a readable format.
>
> **Tip:** Use `--` for inline comments: `GetPrefs("Comp.FrameFormat.Rate") -- Returns TL FPS`
>
> **Tip:** Name nodes *after* wiring expressions — renaming a node updates the expression reference.

---

## 📦 Ready-to-Install Packages

Drop these `.drfx` files directly into DaVinci Resolve via **File → Import → Effects Library**.

| Package | Description |
|---|---|
| [`packages/Background Sets.drfx`](packages/) | Background set collection |
| [`packages/LazyBackgrounds.drfx`](packages/) | Lazy backgrounds pack |
| [`packages/LazyCollage.drfx`](packages/) | Collage templates |
| [`packages/Multiscreen.drfx`](packages/) | Multiscreen layouts |
| [`packages/ResolveAssets.drfx`](packages/) | General Resolve assets |
| [`packages/SwiftTransitions.drfx`](packages/) | Transition pack |

---

## 🎬 Macros & Templates

### Graphics & Titles

| Folder | Description |
|---|---|
| [`macros/graphics/Airwolf`](macros/graphics/Airwolf) | Airwolf title template |
| [`macros/graphics/Animated-Backgrounds`](macros/graphics/Animated-Backgrounds) | 4 animated generators — Color Rays, Color Ripples, Logo Wall, Trippy |
| [`macros/graphics/Gravity-Title-Suite`](macros/graphics/Gravity-Title-Suite) | 185 title variants across 5 categories (see below) |
| [`macros/graphics/The-Missing-3D-Titles`](macros/graphics/The-Missing-3D-Titles) | 23 3D titles and lower thirds |
| [`macros/graphics/Chapter-Icon-V2.0.0`](macros/graphics/Chapter-Icon-V2.0.0) | Chapter icon motion graphic |

**Gravity Title Suite breakdown:**
- `#01 Gravity One Line` — 45 single line title variants
- `#02 Gravity Two Lines` — 45 two line variants
- `#03 Gravity Three Lines` — 45 three line variants
- `#04 Gravity Lower Thirds` — 25 lower thirds (GTS + Lower series)
- `#05 Gravity Callouts` — 25 callout variants

### YouTube Pack

| Folder | Description |
|---|---|
| [`macros/youtube/New-YT`](macros/youtube/New-YT) | 55 YouTube toolkit templates |

**Includes:** Batteries, Battery Bar/Meter, Circle Wipe, Circular Progress, Color Element Tool, Countdown Timer, Diamond Screen, Element Tool, End Cards, End Elements, End Screen, Fashion End Screen, Flat Screens, Frame Progress, Full Subscriber Bar, Intro Panel, Live Countdown, Logo Record, Mentour Tags, Opener, Progress Dot, See Through, Side Opener, Six Bars, Slice Panel, Social Corner/Tags, Sound On, Spec End, Spinners, Subscribe animations, Twin Opaque

### Counters & Timers

| Folder | Description |
|---|---|
| [`macros/counters/Counters_Pro`](macros/counters/Counters_Pro) | Counter templates collection |
| [`macros/counters/CounterPro01`–`09`](macros/counters/) | CounterPro series (9 variants) |
| [`macros/timers/sTimer01`](macros/timers/sTimer01) | Simple timer v1 |
| [`macros/timers/sTimer04`](macros/timers/sTimer04) | Simple timer v4 |
| [`macros/timers/sTimer05`](macros/timers/sTimer05) | Simple timer v5 |

### Multi-screens & Layouts

| Folder | Description |
|---|---|
| [`macros/layouts/MultiScreens`](macros/layouts/MultiScreens) | DaVinci Resolve multi-screen layouts |
| [`macros/layouts/MultiScreen16`](macros/layouts/MultiScreen16) | 16-screen macro |
| [`macros/layouts/MultiScreen11Basic`](macros/layouts/MultiScreen11Basic) | 11-screen basic layout |
| [`macros/layouts/SplitScreen01`](macros/layouts/SplitScreen01) | Split screen v1 |
| [`macros/layouts/SplitScreen02`](macros/layouts/SplitScreen02) | Split screen v2 |
| [`macros/layouts/SplitScreen03`](macros/layouts/SplitScreen03) | Split screen v3 |
| [`macros/layouts/Vertical_Pip_Pro`](macros/layouts/Vertical_Pip_Pro) | Vertical picture-in-picture |
| [`macros/layouts/Picture-in-Picture_pro`](macros/layouts/Picture-in-Picture_pro) | Custom PIP |

### Text & Typography

| Folder | Description |
|---|---|
| [`macros/text/AdvancedTextMacroNode`](macros/text/AdvancedTextMacroNode) | Text++ advanced macro node |
| [`macros/text/TextControls`](macros/text/TextControls) | Text node as a macro with controls |
| [`macros/text/Typography-02`](macros/text/Typography-02) | Typography with logos |
| [`macros/text/Titles`](macros/text/Titles) | Title set |
| [`macros/text/WordByWord_Pro`](macros/text/WordByWord_Pro) | Word-by-word reveal |
| [`macros/text/DualTitle`](macros/text/DualTitle) | Dual title layout |

### Inspector & Panels

| Folder | Description |
|---|---|
| [`macros/inspector/FloatingPanels`](macros/inspector/FloatingPanels) | Floating panel template |
| [`macros/inspector/FloatingPanelsPro`](macros/inspector/FloatingPanelsPro) | Floating panels pro |
| [`macros/inspector/WebCamPro`](macros/inspector/WebCamPro) | Next-gen inspector / webcam |
| [`macros/inspector/Inspector-Logo-Code`](macros/inspector/Inspector-Logo-Code) | Logo displayed in node inspector |

---

## 🧮 Expression Reference

Copy-paste expressions for node parameters and Styled Text inputs.

| Folder | Contents |
|---|---|
| [`time/`](time/) | Frame, time, speed, rotation |
| [`comp/`](comp/) | Comp length, resolution, FPS via `GetPrefs` |
| [`text/`](text/) | String ops, write-on, DataWindow, StyledText |
| [`masks/`](masks/) | Rectangle & mask position expressions |
| [`easing/`](easing/) | Full easing curve library — Sine through Back |
| [`switches/`](switches/) | `iif`, dissolve switch, TimeStretcher, node cross-reference |
| [`random/`](random/) | Random values, seeded random, decay oscillation |
| [`inspector/`](inspector/) | `UserControls` — buttons and sliders in node inspector |
| [`os-date/`](os-date/) | Date & time display via `os.date()` |
| [`examples/`](examples/) | Full working expression examples |
| [`expressions-extra/`](expressions-extra/) | Additional expression workflows |

---

## 🛠 Tools & Scripts

| Folder | Description |
|---|---|
| [`tools/VSCode-Snippets`](tools/VSCode-Snippets) | VS Code snippets for Resolve/Fusion development |
| [`tools/Resolve_Script`](tools/Resolve_Script) | Japanese translation scripts |
| [`tools/Resolve-Magic`](tools/Resolve-Magic) | Resolve magic utilities |

---

## Contributing

PRs welcome — see [CONTRIBUTING.md](CONTRIBUTING.md) for how to add expressions, macros, or scripts.

## Buy the Author a Coffee

If this saves you time: [buymeacoffee.com/mrjholt](https://www.buymeacoffee.com/mrjholt)
