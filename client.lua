-- StreetPerformance (R3D): shows or hides the car lifts of the map, see config.lua.
-- Each lift is an entity set of the interior. The game forgets the state of the sets when the interior is unloaded,
-- so the script looks every few seconds whether it still fits. It changes something only when it does not.

local INTERIOR = vector3(-101.5, -1802.3, 28.0)     -- a point in the middle of the workshop
local BAYS = 5
local NEAR, FAR = 2000, 5000                        -- ms between two looks
local RANGE = 400.0                                 -- metres; beyond this the interior is not loaded

local function wanted(bay)
    local lifts = Config and Config.CarLifts
    if type(lifts) == 'table' then return lifts[bay] ~= false end
    return lifts ~= false                           -- nothing set: show the lifts
end

local function update()
    local interior = GetInteriorAtCoords(INTERIOR.x, INTERIOR.y, INTERIOR.z)
    if interior == 0 or not IsValidInterior(interior) then return end

    local changed = false
    for bay = 1, BAYS do
        local set, show = 'r3d_sp_lift_' .. bay, wanted(bay)
        local active = IsInteriorEntitySetActive(interior, set)
        active = active == true or active == 1
        if active ~= show then
            if show then
                ActivateInteriorEntitySet(interior, set)
            else
                DeactivateInteriorEntitySet(interior, set)
            end
            changed = true
        end
    end
    if changed then RefreshInterior(interior) end
end

CreateThread(function()
    while true do
        local near = #(GetEntityCoords(PlayerPedId()) - INTERIOR) < RANGE
        if near then update() end
        Wait(near and NEAR or FAR)
    end
end)
