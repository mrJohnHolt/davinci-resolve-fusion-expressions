-- TEXT & STRING EXPRESSIONS
-- Most of these go in a Text+ / Text1 node's Styled Text expression input

-- Return text content from another Text node
Text1.StyledText.Value
Text1.StyledText[0]  -- alternative form

-- Concatenate two Text node values
Text1.StyledText.Value .. Text2.StyledText.Value

-- String length
string.len(Text1.StyledText.Value)

-- Number of lines
_, mylines = string.gsub(Text1.StyledText.Value, "\n", ""); return mylines

-- Number of spaces
_, myspaces = string.gsub(Text1.StyledText.Value, "%s", ""); return myspaces

-- Number of letters (not including spaces)
_, myletters = string.gsub(Text1.StyledText.Value, "%a", ""); return myletters

-- Number of lowercase characters (numbers included)
_, mylower = string.gsub(Text1.StyledText.Value, "%l", ""); return mylower

-- Number of UPPERCASE characters
_, myupper = string.gsub(Text1.StyledText.Value, "%u", ""); return myupper

-- Number of alphanumeric characters
_, alphanumeric = string.gsub(Text1.StyledText.Value, "%w", ""); return alphanumeric

-- Number of vowels
_, myvow = string.gsub(Text1.StyledText.Value, "[AEIOUaeiou]", ""); return myvow

-- Everything except vowels (includes spaces, controls & numbers)
_, novow = string.gsub(Text1.StyledText.Value, "[^AEIOUaeiou]", ""); return novow

-- Number of digits
_, mydigits = string.gsub(Text1.StyledText.Value, "%d", ""); return mydigits

-- Number of punctuation characters
_, punctuation = string.gsub(Text1.StyledText.Value, "%p", ""); return punctuation

-- Number of control characters
_, controlchar = string.gsub(Text1.StyledText.Value, "%c", ""); return controlchar

-- Number of hexadecimal digits
_, myhex = string.gsub(Text1.StyledText.Value, "%x", ""); return myhex

-- Number of non-letters (change lowercase pattern letter to get complement)
_, myletters = string.gsub(Text1.StyledText.Value, "%A", ""); return myletters

-- -------------------------
-- WRITE-ON EXPRESSIONS
-- -------------------------

-- One letter per frame
time / (comp.RenderEnd / fps)

-- Two letters per frame
time / (comp.RenderEnd / fps) * 2

-- Write on within half the comp (framerate-safe for odd fps like 23.976)
time / (comp.RenderEnd / comp:GetPrefs("Comp.FrameFormat.Rate")) / 2

-- Write-on speed controlled by a slider (add integer slider "WriteOn" with steps of 2)
time / (comp.RenderEnd / comp:GetPrefs("Comp.FrameFormat.Rate")) / (Text1.WriteOn)

-- -------------------------
-- DATA WINDOW (text bounds)
-- -------------------------

-- Height of the text DataWindow
((Text1.Output.DataWindow[4] - Text1.Output.DataWindow[2]) / Text1.Output.Height)

-- Width of the text DataWindow
((Text1.Output.DataWindow[3] - Text1.Output.DataWindow[1]) / Text1.Output.Width)

-- DataWindow reference: [1]=left, [2]=top, [3]=right, [4]=bottom

-- -------------------------
-- SCRAMBLED TEXT
-- -------------------------

-- End scramble at halfway point (with delay slider 0 to 0.25)
min(time / (comp.RenderEnd / 2), 1) - (Text1.Delay)

-- Scramble from scrambled to word
1 - (time / comp.RenderEnd)
