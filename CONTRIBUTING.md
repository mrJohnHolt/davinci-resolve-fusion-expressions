# Contributing to the DaVinci Resolve & Fusion Lua Library

Thanks for wanting to contribute! This library grows through community knowledge — if you've figured something out in Fusion, chances are someone else is searching for it right now.

---

## What We're Looking For

- **Expressions** — anything that goes in a node's expression input
- **Lua scripts** — comp scripts, tool scripts, automation
- **Macros** — `.setting` files with `UserControls` inspector customisation
- **Fuses** — custom nodes written in Lua
- **VS Code snippets** — anything that speeds up Fusion development
- **Fixes or improvements** — corrections to existing expressions, better comments, clearer examples

---

## How to Submit

### Step 1 — Fork the repo

Click **Fork** at the top right of the GitHub page. This creates your own copy.

### Step 2 — Add your contribution

Put your file in the right folder:

| What you're adding | Where it goes |
|---|---|
| Time / frame expressions | `time/` |
| Comp length / resolution / FPS | `comp/` |
| Text & string expressions | `text/` |
| Mask & rectangle expressions | `masks/` |
| Easing curves | `easing/` |
| Switches, iif, conditionals | `switches/` |
| Random expressions | `random/` |
| Inspector / UserControls | `inspector/` |
| Date & time (`os.date`) | `os-date/` |
| Full working examples | `examples/` |
| Macros — counters & timers | `macros/counters/` or `macros/timers/` |
| Macros — layouts & screens | `macros/layouts/` |
| Macros — text & titles | `macros/text/` |
| Macros — inspector & panels | `macros/inspector/` |
| Macros — graphics | `macros/graphics/` |
| Scripts & tools | `tools/` |

If nothing fits, just put it somewhere sensible and mention it in your PR — we'll figure out the right home together.

### Step 3 — Comment your code

Every expression should have a comment explaining:
- What it returns or does
- Which node/parameter it works on
- Any gotchas or requirements

**Good example:**
```lua
-- Count down in seconds based on comp length (when fps is unknown)
-- Use on: Text node Styled Text expression
ceil((comp.RenderEnd - time) / comp:GetPrefs("Comp.FrameFormat.Rate"))
```

**Not so helpful:**
```lua
ceil((comp.RenderEnd - time) / comp:GetPrefs("Comp.FrameFormat.Rate"))
```

### Step 4 — Submit a Pull Request

1. Push your changes to your fork
2. Go to the original repo on GitHub
3. Click **Compare & pull request**
4. Write a short description of what you've added and why it's useful
5. Submit — we'll review it and merge it in

---

## Guidelines

- **Test before submitting** — paste the expression into a Text node or parameter and confirm it works
- **One topic per PR** — a PR adding easing expressions is easier to review than one mixing easing + timers + masks
- **Plain comments** — write for someone new to Fusion, not just experts
- **No AI-generated expressions** unless you've tested them yourself — untested expressions waste everyone's time
- **Credit yourself** — add a comment with your name or forum handle if you want attribution

---

## Not Sure Where to Start?

Check the [Issues tab](../../issues) for open requests — these are expressions or features people have asked for but no one has built yet.

Or just share what you've been using. If it's in your personal toolkit, it probably belongs here.

---

## Community

The main Fusion dev community lives at [We Suck Less](https://www.steakunderwater.com/wesuckless/) — great place to discuss ideas before submitting.

Packages can also be submitted to [Reactor](https://www.steakunderwater.com/wesuckless/viewtopic.php?t=3067), the Fusion community package manager.
