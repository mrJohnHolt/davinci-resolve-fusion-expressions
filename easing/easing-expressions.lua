-- EASING EXPRESSIONS FOR DAVINCI RESOLVE FUSION
-- All expressions produce a 0-to-1 progression across the comp length.
-- Use on any numeric parameter (Size, Opacity, Position, etc.)
-- Based on easings.net curve definitions, adapted for Fusion Lua.

local t = time / comp.RenderEnd  -- normalised time 0..1

-- -------------------------
-- SINE
-- -------------------------
-- easeInSine
1 - cos((time / comp.RenderEnd * pi) / 2)

-- easeOutSine
sin(((time / comp.RenderEnd) * pi) / 2)

-- easeInOutSine
-(cos(pi * (time / comp.RenderEnd)) - 1) / 2

-- -------------------------
-- QUAD
-- -------------------------
-- easeInQuad
(time / comp.RenderEnd) * (time / comp.RenderEnd)

-- easeOutQuad
1 - (1 - (time / comp.RenderEnd)) * (1 - (time / comp.RenderEnd))

-- easeInOutQuad
iif((time / comp.RenderEnd) < 0.5,
    2 * (time / comp.RenderEnd) * (time / comp.RenderEnd),
    1 - pow(-2 * (time / comp.RenderEnd) + 2, 2) / 2)

-- -------------------------
-- CUBIC
-- -------------------------
-- easeInCubic
(time / comp.RenderEnd) ^ 3

-- easeOutCubic
1 - (1 - time / comp.RenderEnd) ^ 3

-- easeInOutCubic
iif((time / comp.RenderEnd < 0.5),
    (((time / comp.RenderEnd) ^ 3) * 4),
    1 - (((1 - time / comp.RenderEnd) ^ 3) * 4))

-- -------------------------
-- QUART
-- -------------------------
-- easeInQuart
(time / comp.RenderEnd) ^ 4

-- easeOutQuart
1 - pow(1 - (time / comp.RenderEnd), 4)

-- easeInOutQuart
iif((time / comp.RenderEnd) < 0.5,
    8 * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd),
    1 - pow(-2 * (time / comp.RenderEnd) + 2, 4) / 2)

-- -------------------------
-- QUINT
-- -------------------------
-- easeInQuint
(time / comp.RenderEnd) ^ 5

-- easeOutQuint
1 - pow(1 - (time / comp.RenderEnd), 5)

-- easeInOutQuint
iif((time / comp.RenderEnd) < 0.5,
    16 * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd),
    1 - pow(-2 * (time / comp.RenderEnd) + 2, 5) / 2)

-- -------------------------
-- EXPO
-- -------------------------
-- easeInExpo
pow(2, 10 * (time / comp.RenderEnd) - 10)

-- easeOutExpo
1 - pow(2, -10 * (time / comp.RenderEnd))

-- easeInOutExpo
iif((time / comp.RenderEnd) < 0.5,
    pow(2, 20 * (time / comp.RenderEnd) - 10) / 2,
    (2 - pow(2, -20 * (time / comp.RenderEnd) + 10)) / 2)

-- -------------------------
-- CIRC
-- -------------------------
-- easeInCirc
1 - sqrt((1 - (time / comp.RenderEnd) ^ 2))

-- easeOutCirc
sqrt(1 - pow((time / comp.RenderEnd) - 1, 2))

-- easeInOutCirc
iif((time / comp.RenderEnd < 0.5),
    (1 - sqrt((1 - (2 * (time / comp.RenderEnd)) ^ 2))) / 2,
    (sqrt(1 - (-2 * (time / comp.RenderEnd) + 2) ^ 2) + 1) / 2)

-- -------------------------
-- BACK (overshoots)
-- -------------------------
-- easeInBack
(1.70158 + 1) * (time / comp.RenderEnd) * (time / comp.RenderEnd) * (time / comp.RenderEnd) - 1.70158 * (time / comp.RenderEnd) * (time / comp.RenderEnd)

-- easeOutBack
1 + (1.70158 + 1) * pow((time / comp.RenderEnd) - 1, 3) + 1.70158 * pow((time / comp.RenderEnd) - 1, 2)

-- easeInOutBack
iif((time / comp.RenderEnd) < 0.5,
    (pow(2 * (time / comp.RenderEnd), 2) * ((2.594909 + 1) * 2 * (time / comp.RenderEnd) - 2.594909)) / 2,
    (pow(2 * (time / comp.RenderEnd) - 2, 2) * ((2.594909 + 1) * ((time / comp.RenderEnd) * 2 - 2) + 2.594909) + 2) / 2)
