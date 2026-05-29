-- DATE & TIME EXPRESSIONS
-- Uses Lua's os.date() function inside a Text node's Styled Text expression

-- Return today's date (locale format, e.g. 09/16/98)
Text1.StyledText = os.date('%x')

-- -------------------------
-- FORMAT CODES
-- -------------------------
-- %a  abbreviated weekday name (e.g., Wed)
-- %A  full weekday name (e.g., Wednesday)
-- %b  abbreviated month name (e.g., Sep)
-- %B  full month name (e.g., September)
-- %c  date and time (e.g., 09/16/98 23:48:10)
-- %d  day of the month [01-31]
-- %H  hour, 24-hour clock [00-23]
-- %I  hour, 12-hour clock [01-12]
-- %M  minute [00-59]
-- %m  month [01-12]
-- %p  either "am" or "pm"
-- %S  second [00-61]
-- %w  weekday [0-6 = Sunday-Saturday]
-- %x  date (e.g., 09/16/98)
-- %X  time (e.g., 23:48:10)
-- %Y  full year (e.g., 1998)
-- %y  two-digit year [00-99]
-- %%  the character %

-- Examples:
os.date('%A, %B %d %Y')   -- Wednesday, September 16 1998
os.date('%H:%M:%S')       -- 23:48:10
os.date('%d/%m/%Y')       -- 16/09/1998

-- -------------------------
-- OPEN URLs / LOCAL FILES
-- -------------------------

-- Open a local HTML file in the default browser (Windows)
os.execute("start ../galleries/gallery.html")

-- Open a local HTML file in the default browser (Mac)
os.execute("open ../galleries/gallery.html")

-- Open a webpage (Mac)
os.execute('open "" "https://another-davinci-resolve-blog.blogspot.com/"')

-- Open a webpage (Windows)
os.execute('start "" "https://another-davinci-resolve-blog.blogspot.com/"')
