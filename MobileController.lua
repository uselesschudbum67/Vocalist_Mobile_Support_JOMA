-- MOBILE CONTROLLER V5 - GitHub launcher
-- This file downloads and runs the full controller source from your repository.
-- It keeps the complete controller code in GitHub, so you do not need to paste
-- the 800+ line script into Delta Executor.

local URL = "https://raw.githubusercontent.com/uselesschudbum67/Vocalist_Mobile_Support_JOMA/main/.github/workflows/blank.yml"

local ok, source = pcall(function()
    return game:HttpGet(URL)
end)

if not ok or type(source) ~= "string" or #source == 0 then
    error("Mobile Controller V5: Could not download the script from GitHub.")
end

local compile, compileError = loadstring(source)

if type(compile) ~= "function" then
    error("Mobile Controller V5: The downloaded file could not be compiled: " .. tostring(compileError))
end

compile()
