-- TIME & FRAME EXPRESSIONS
-- Use these on numeric parameters (Angle, Size, Position, etc.)
-- Best tested via a Text node's Styled Text expression input

-- Current frame number
time

-- Previous frame value (n = how many frames back)
time - 1
time - 10  -- 10 frames back

-- Negative frame (rotates clockwise on Angle parameter)
-time

-- Positive frame (rotates anti-clockwise on Angle parameter)
time

-- Speed control via division (higher = slower)
time / 600

-- Speed control via multiplication (higher = faster)
time * 600

-- 1 full rotation per second (use on Angle parameter)
(time * 360) / fps

-- 1 full rotation every 2 seconds
(time * 360) / (fps * 2)

-- Divide copies equally around a circle (use on Duplicate node Angle)
360 / copies

-- Count up in whole seconds
ceil(time / fps)

-- Count up in whole seconds (when fps is unknown)
ceil(time / comp:GetPrefs("Comp.FrameFormat.Rate"))

-- Count down in seconds based on comp length
ceil((comp.RenderEnd - time) / fps)

-- Count down in seconds based on comp length (when fps is unknown)
ceil((comp.RenderEnd - time) / comp:GetPrefs("Comp.FrameFormat.Rate"))

-- Count down from 30 to 0 in whole numbers
max(floor(30 - (time / fps)), 0)

-- Fake countdown timer display (e.g. 9:30, 9:29...)
-- Use on a Text node's Styled Text expression
Text("9:" .. max(30 - floor(time / comp:GetPrefs("Comp.FrameFormat.Rate")), 0))

-- Fake countdown timer with slider controls
-- Add a slider N1 to control start value
max(floor((Text1.N1 + 1) - (time / comp:GetPrefs("Comp.FrameFormat.Rate"))), 0)
