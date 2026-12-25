Config = {}

-- Car lifts of the five workshop bays (bay 1 is the one next to the reception, the numbers are on the floor and the wall).
--   true  = the map shows its own lift
--   false = the bay stays empty, for a mechanic script that places its own lifts (e.g. JG-Mechanic)
-- To switch all five at once you can also write:  Config.CarLifts = false
-- Restart the resource after a change. The positions of the bays are in README.md.
Config.CarLifts = {
    [1] = true,
    [2] = true,
    [3] = true,
    [4] = true,
    [5] = true,
}
