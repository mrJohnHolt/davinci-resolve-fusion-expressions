-- SWITCH, DISSOLVE & CONDITIONAL EXPRESSIONS

-- -------------------------
-- iif (inline if-then-else)
-- -------------------------

-- Toggle a value based on a condition
-- Sets value to 1 if Merge1.Blend > 0.5, otherwise 0
iif(Merge1.Blend > 0.5, 1, 0)

-- Equivalent using operators
(Merge1.Blend > 0.5) and 1 or 0

-- -------------------------
-- IF / ELSE (multi-line)
-- -------------------------

-- Colon prefix required for multi-line if/else
:if time < 10 then return 0; else return 90; end

-- -------------------------
-- DISSOLVE SWITCH
-- -------------------------
-- A Dissolve node acts as a switch between background (0) and foreground (1).

-- Switch from background to foreground at the comp halfway point
iif((comp.RenderEnd - time) < (comp.RenderEnd / 2), 0, 1)

-- -------------------------
-- COMBO BOX SWITCH (linked dissolves)
-- -------------------------
-- Link multiple Dissolve nodes to an Animation combo control

-- Switch 01 Expression
iif(Animation >= 1, 1, 0)

-- Switch 02 Expression (chains from first switch)
iif(Switch02.Animation > 1, 1, 0)

-- -------------------------
-- TIMESTRETCHER — Animation Pause
-- -------------------------
-- Pauses an animation at Hold_Frame for Hold_Time frames.
-- Add two EditControls (sliders) named Hold_Frame and Hold_Time.
time < Hold_Frame and time or time > Hold_Frame + Hold_Time and time - Hold_Time or Hold_Frame

-- -------------------------
-- CROSS-NODE VALUE REFERENCE
-- -------------------------

-- Reference a property of another node (e.g. Angle of Transform1)
Transform1:Angle

-- Get a node's value at a specific frame
Rectangle1:GetValue("Width", 10)  -- width of Rectangle1 at frame 10

-- Get a node's value at the current frame
Rectangle1.Width

-- Get the X coordinate of a Point from the previous frame
Merge1:GetValue("Center", time - 1).X

-- Reference a control on the same node at a different time
self:GetValue("Width", time - 1)

-- Get value from a connected input node
-- Pattern: self:GetSourceTool("[input name]"):GetValue("[parameter]", time)
self:GetSourceTool("EffectMask"):GetValue("Width", time * 2)
