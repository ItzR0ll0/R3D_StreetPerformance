-- Optional, see Config.OcclusionFix in config.lua.
-- The old warehouse of the game has an invisible block that hides everything behind it. This map removes it, but another map
-- with the same file can bring it back. If the option is on, these blocks are ignored while the camera is in or near the shop.

if not (Config and Config.OcclusionFix == true) then return end

local ORIGIN = vector3(-101.527, -1802.288, 0.0)
local COS, SIN = 0.6427876, 0.7660444            -- the building stands turned by 50 degrees
local MARGIN = 30.0                              -- metres around the building
local MIN_X, MAX_X = -14.6 - MARGIN, 15.6 + MARGIN
local MIN_Y, MAX_Y = -34.2 - MARGIN, 35.5 + MARGIN
local MIN_Z, MAX_Z = 15.0, 65.0

local function cameraIsNear()
    local c = GetFinalRenderedCamCoord()
    local dx, dy = c.x - ORIGIN.x, c.y - ORIGIN.y
    local x, y = COS * dx + SIN * dy, COS * dy - SIN * dx
    return x > MIN_X and x < MAX_X and y > MIN_Y and y < MAX_Y and c.z > MIN_Z and c.z < MAX_Z
end

CreateThread(function()
    while true do
        if cameraIsNear() then
            DisableOcclusionThisFrame()
            Wait(0)
        else
            Wait(1000)
        end
    end
end)
