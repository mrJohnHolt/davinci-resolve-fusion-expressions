-- RANDOM EXPRESSIONS

-- Simple random value changing every 6 frames (returns 0 or 1)
:randomseed(floor(time / 6)); return random()

-- Random value between 0 and 20, holds at 20 after frame 30
iif(time >= 0 and time <= 30, (random(0, 20)), 20)

-- Holds at 5 until frame 10, then random 0-20, stops at 20 after frame 30
iif(time < 10, 5, iif(time >= 0 and time <= 30, (random(0, 20)), 20))

-- Decay oscillation (great for spring/bounce effects)
-- Add a CustomTool with sliders for freq, amplitude, decay
:freq = 0.1; amplitude = 3.5; decay = 0.1;
 y = amplitude * math.cos(freq * time * 2 * math.pi) / math.exp(decay * time);
 function hello() x = time * 0.02; return x; end;
 return (y + hello());
