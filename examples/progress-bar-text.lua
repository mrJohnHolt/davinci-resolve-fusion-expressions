-- EXAMPLE: Progress Bar Text Node
--
-- Paste into a Text+ node's Styled Text expression input.
-- Shows "Progress: 0%" → "Progress: 100%" across the comp.

"Progress: " .. ceil(time / comp.RenderEnd * 100) .. "%"

-- -------------------------
-- VARIANT: Countdown percentage
-- -------------------------
"Progress: " .. ceil((1 - time / comp.RenderEnd) * 100) .. "%"

-- -------------------------
-- VARIANT: Loading counter
-- -------------------------
-- Shows "Loading 1/10", "Loading 2/10" etc.
-- Replace fps with your actual framerate if not available as a variable
"Loading " .. ceil(time / 24) .. "/" .. ceil(comp.RenderEnd / fps)
