-- No-spawn zone of this map, read by the R3D_NoSpawnZones resource (this file is data: the map never runs it).
-- Without R3D_NoSpawnZones the map still works; NPCs just spawn as normal.
-- Only the building is covered: the streets and the car park keep their NPCs and traffic.
return {
    zones = {
        {
            name = 'R3D StreetPerformance: workshop, showroom and lounge',
            points = {
                vec2(-84.71, -1835.46),
                vec2(-65.30, -1812.32),
                vec2(-118.69, -1767.52),
                vec2(-138.11, -1790.65),
            },
            minZ = 25.0, maxZ = 36.0,
            peds = true, parkedCars = true, traffic = false,
        },
    },
}
