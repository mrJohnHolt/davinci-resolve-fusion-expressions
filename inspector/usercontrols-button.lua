-- INSPECTOR CUSTOMISATION: Adding a Button to a Node
--
-- Place this BELOW the ViewInfo line in a .fuse or .setting file:
--   ViewInfo = OperatorInfo { Pos = { 0, 82.5 } },
--
-- This adds a clickable button to the node's Controls tab
-- that opens a URL in the default browser (cross-platform).

UserControls = ordered() {
    ScriptButton = {
        LINKS_Name = "ScriptButton",
        LINKID_DataType = "Number",
        INPID_InputControl = "ButtonControl",
        INP_Integer = false,
        BTNCS_Execute = [[
            os.execute('open "" "https://another-davinci-resolve-blog.blogspot.com/"')   -- Mac
            os.execute('start "" "https://another-davinci-resolve-blog.blogspot.com/"')  -- Windows
        ]],
        ICS_ControlPage = "Controls"
    }
}

-- -------------------------
-- SLIDER CONTROL EXAMPLE
-- -------------------------
-- Add a slider named "WriteOn" with integer steps of 2
-- to let users control write-on speed:

UserControls = ordered() {
    WriteOn = {
        LINKS_Name = "WriteOn",
        LINKID_DataType = "Number",
        INPID_InputControl = "SliderControl",
        INP_Default = 1.0,
        INP_Integer = true,
        INP_MinScale = 1,
        INP_MaxScale = 10,
        ICS_ControlPage = "Controls"
    }
}

-- Then reference it in an expression:
-- time / (comp.RenderEnd / comp:GetPrefs("Comp.FrameFormat.Rate")) / (Text1.WriteOn)
