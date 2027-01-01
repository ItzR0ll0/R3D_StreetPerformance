**[Store](https://r3d-store.vercel.app/store)** | **[Discord](https://discord.com/invite/zKsN43KTgk)**

# StreetPerformance

![Front](images/front.jpg)

Free mechanic shop MLO for FiveM, located on Grove Street.


## What's inside

15 rooms over two floors with a custom exterior:

- Workshop with 5 lift bays, dyno and fabrication area
- Paint shop with prep bay, spray booth and mixing room
- Reception and showroom
- Parts room, staff room and restrooms
- Lounge with a bar, pool table and arcade
- Admin office and boss office overlooking the workshop

## Car lifts

If your mechanic script places its own lifts (JG-Mechanic for example), turn off the ones in the map in `config.lua`:

```lua
Config.CarLifts = {
    [1] = false,   -- empty bay
    [2] = true,    -- map lift
    [3] = true,
    [4] = true,
    [5] = true,
}
```

Use `Config.CarLifts = false` to remove all of them.

| Bay | Coords |
|---|---|
| 1 | `vec4(-82.08, -1806.34, 26.15, 140.0)` |
| 2 | `vec4(-86.83, -1802.35, 26.15, 140.0)` |
| 3 | `vec4(-91.58, -1798.37, 26.15, 140.0)` |
| 4 | `vec4(-96.33, -1794.38, 26.15, 140.0)` |
| 5 | `vec4(-101.08, -1790.39, 26.15, 140.0)` |

## Street disappears behind the windows?

Another map on your server is replacing `lr_sc1_occl_00.ymap`. Remove the other copy, or turn this on in `config.lua`:

```lua
Config.OcclusionFix = true
```

<sub>Causes FPS drops in and near the shop. Off by default, only turn it on if you need it.</sub>

## Install

1. Download it and make sure the folder is named `R3D_StreetPerformance`
2. Drop it in your `resources` folder
3. Add `ensure R3D_StreetPerformance` to your `server.cfg`

Needs game build 2060 or higher.

Optional: [R3D_NoSpawnZones](https://github.com/ItzR0ll0/R3D_NoSpawnZones) keeps NPCs from spawning inside the shop.

## Preview

![Street side](images/street.jpg)
![Workshop](images/workshop.jpg)
![Lounge](images/lounge.jpg)
![Boss office](images/office.jpg)
![Showroom](images/showroom.jpg)

## License

GPL-3.0. Original GTA V assets belong to Rockstar Games.
