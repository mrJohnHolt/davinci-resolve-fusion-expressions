-- COMP / TIMELINE EXPRESSIONS
-- Reference comp length, resolution, and FPS

-- Total number of frames in the comp
comp.RenderEnd

-- Halfway frame of the comp
comp.RenderEnd / 2

-- Number of frames in the comp (using RenderStart)
(comp.RenderEnd - comp.RenderStart)

-- Progress from 0 to 1 across the full comp (great for responsive animation)
time / comp.RenderEnd

-- Progress from 1 to 0 (reverse)
1 - (time / comp.RenderEnd)

-- Progress 0 to 1 within the first 50% of the comp
(1 - (time / comp.RenderEnd) * 2)

-- Percentage up through the comp
ceil(time / comp.RenderEnd * 100)

-- Percentage up as a string with % sign (for Text nodes)
ceil(time / comp.RenderEnd * 100) .. "%"

-- Percentage down through the comp
ceil((1 - time / comp.RenderEnd) * 100)

-- Percentage down as a string (for Text nodes)
ceil((1 - time / comp.RenderEnd) * 100) .. "%"

-- "Progress: XX%" up
"Progress: " .. ceil(time / comp.RenderEnd * 100) .. "%"

-- "Progress: XX%" down
"Progress: " .. ceil((1 - time / comp.RenderEnd) * 100) .. "%"

-- Loading counter (e.g. "Loading 2/10")
"Loading " .. ceil(time / 24) .. "/" .. ceil(comp.RenderEnd / fps)

-- Timeline FPS
comp:GetPrefs("Comp.FrameFormat.Rate")

-- Timeline width in pixels (e.g. 1920 for HD)
comp:GetPrefs("Comp.FrameFormat.Width")

-- Timeline height in pixels (e.g. 1080 for HD)
comp:GetPrefs("Comp.FrameFormat.Height")

-- Actual input resolution width (e.g. 3840 for 4K on an HD timeline)
self.Input.OriginalWidth

-- Actual input resolution height
self.Input.OriginalHeight

-- Percentage complete of a "Wipe On" stroke effect
math.floor(PolylineStroke1.WriteOnEnd * 100) .. "%"

-- Count up based on a circle's radius
math.floor(Circle1.Radius * 100)

-- Percentage of a Rectangle mask width
math.floor(Rectangle1.Width * 50) .. "%"

-- Animate from 0% to 100% between frame 25 and frame 200
-- Before frame 25: 0%, After frame 200: 100%
iif(time >= 25 and time <= 200,
    ceil(((time - 25) / (200 - 25) * 100)) .. "%",
    iif(time < 25, "0%", "100%"))

-- KeyframeStretcher: responsive to GlobalIn/Out range
min(Background1.GlobalOut, F1.FPS)
