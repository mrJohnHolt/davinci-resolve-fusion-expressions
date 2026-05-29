-- MASK & RECTANGLE EXPRESSIONS
-- Reference mask dimensions and positions

-- Bottom position of a Rectangle mask
floor(-1 * ((Rectangle1.Height)) / 2)
floor(-Rectangle1.Height) / 2  -- equivalent

-- Top position of a Rectangle mask
floor((Rectangle1.Height) / 2)

-- Top position as a Point
Point(Rectangle1.Center.X, (Rectangle1.Center.Y + (Rectangle1.Height / 2)))

-- Bottom position as a Point
Point(Rectangle1.Center.X, (Rectangle1.Center.Y - (Rectangle1.Height / 2)))

-- Right position as a Point
Point(Rectangle1.Center.X + (Rectangle1.Width / 2))

-- Left position as a Point
Point(Rectangle1.Center.X - (Rectangle1.Width / 2))

-- Place edge of an item on the inside left of a mask
Point(Rectangle1.Center.Y - (Rectangle1.Width / 2) + (Rectangle1.Width / 2))

-- Place edge of an item on the outside left of a mask
Point(Rectangle1.Center.Y - (Rectangle1.Width / 2) - (Rectangle1.Width / 2))

-- Percentage reading to Empty (% reduces as RectangleMask width shrinks)
math.floor(((Transform1.XSize * 100) - 100) + 100) .. "%"

-- Percentage reading to Full (% increases as RectangleMask width shrinks)
math.floor((100 - Transform1.XSize * 100)) .. "%"
