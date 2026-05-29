# DaVinci Resolve & Fusion Expressions

A community reference library of Lua expressions for DaVinci Resolve Fusion — covering time, text, masks, easing, inspector customisation, and more.

Originally documented on [Another DaVinci Resolve Blog](https://another-davinci-resolve-blog.blogspot.com/2021/03/davinci-resolve-expressions.html) by [@mrJohnHolt](https://github.com/mrJohnHolt).

> **Tip:** Place a Text node in your comp and paste any expression into the Styled Text expression input to see the output in a readable format. Tweak from there.
>
> **Tip:** Use `--` to add inline comments: `GetPrefs("Comp.FrameFormat.Rate") -- Returns TL FPS`
>
> **Tip:** Name nodes *after* wiring expressions — renaming a node updates the expression reference.

---

## Contents

| Folder | What's inside |
|---|---|
| [`time/`](time/) | Frame, time, speed, rotation expressions |
| [`comp/`](comp/) | Comp length, resolution, FPS via `GetPrefs` |
| [`text/`](text/) | String ops, write-on, DataWindow, StyledText |
| [`masks/`](masks/) | Rectangle & mask position expressions |
| [`easing/`](easing/) | Full easing curve library (Sine → Back) |
| [`switches/`](switches/) | Dissolve switch, `iif`, `TimeStretcher` |
| [`random/`](random/) | Random values, seeded random, conditional random |
| [`inspector/`](inspector/) | `UserControls` — adding buttons, sliders to nodes |
| [`os-date/`](os-date/) | Date & time display via `os.date()` |
| [`examples/`](examples/) | Full working `.setting` node examples |

---

## Contributing

PRs welcome. Add expressions with a comment explaining what they return, and which parameter/node type they're best used on.

## Buy the Author a Coffee

If this saves you time: [buymeacoffee.com/mrjholt](https://www.buymeacoffee.com/mrjholt)
