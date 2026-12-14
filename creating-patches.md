# Creating Patches

Impacto supports patching for assets, certain game parameters and extension of certain systems like subtitles and achievements.

## Recommended File Structure (Subject to Change)

Every patch should have `patch.lua` file, it is the root of the patch.

You need to put all of your `.lua` files in `{RootPatchesDir}/{your_patch}/profiles/{gamekey}/`

You need to `include` all of your patch's `.lua` files in `patch.lua` directly or transitively for them to take effect.

Note that your patch will be loaded and applied after all default profiles and order of `includes` matters.

## Patching game parameters

You can check current default parameters in [our repo under the profiles folder](https://github.com/CommitteeOfZero/impacto/tree/master/profiles)

To alter some parameters from a certain menu, system or something else you need to refer to them with a path from root

For example, to alter `SaveFilePath` from `SaveData` (default is [here](https://github.com/CommitteeOfZero/impacto/blob/master/profiles/cclcc/savedata.lua))

```lua
root.SaveData.SaveFilePath = root.BasePaths.RootSavesDir .. "/{gamename}/{lang}/SAVEDATA.DAT",
```

instead of example below, which will override the whole object `SaveData`

```lua
root.SaveData = {
    SaveFilePath =  root.BasePaths.RootSavesDir .. "/{gamename}/{lang}/SAVEDATA.DAT"
}
```

## Patch assets

This can be used for altering in-game text, images, videos or adding new assets like subtitles and achievement mapping.

Put those assets into `{RootPatchesDir}/{your_patch}/gamedata/{gamekey}/` folder.

To replace game assets with the new ones you need `vfs.lua`

For example:

```lua
-- Partial replacement with .mlp
table.insert(root.Vfs.Mounts["bg"],     root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/bg.mlp"       );

-- Option A: mount a folder
root.Vfs.Mounts["movie"] = {root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/movie"};
-- Option B: mount a folder with explicit file order
root.Vfs.Mounts["movie"] = {root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/movie.cls"};

-- Replace script as a folder with strict order and whitelist rule
root.Vfs.Mounts["script"] = {
    {
        Path = root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/script",
        Order = root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/script.cls",
        Whitelist = ".*script.*\\.scx",
    },
};

```

Fields `Order` and `Whitelist` are optional but some games might require them, verify with default profiles.
String in the `Whitelist` is a regular expression.

> [!NOTE] 
> Files not listed in the `Order` file are not mounted. Without `Order`, files in a folder are sorted by path (case-insensitive) and get their IDs by position.

### Insert vs. reassign

Each mount point (`bg`, `movie`, `script`, etc.) is a list of layers. When the game requests a file by ID or name, Impacto searches the layers from last to first and uses the first match.

**`table.insert` adds a layer on top.** Files present in your layer override the originals, and all other files fall back to the layers below. Your patch only needs to contain the files it changes.

```lua
table.insert(root.Vfs.Mounts["bg"], root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/bg.mlp");
```

**Reassigning replaces the whole list.** There is no fallback to the original files, so your mount must include every file the game needs.

```lua
root.Vfs.Mounts["movie"] = {root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/movie"};
```

`table.insert` is best used with `.mlp`, which lets you set the ID of each file explicitly. A folder or `.cls` layer assigns IDs by position, so inserting a partial one may override the wrong files.

If several patches or lines insert into the same mount point, the one inserted last wins.


### .mlp Format

MLP is a special format for partially modifying archives.

The structure is:

`relative/path/to/asset, id`, where `id` is the id in the corresponding archive

```csv
bg/title.png,12
bg/menu.png,13
```

### .cls Format

cls is a special format for ordering files, sometimes games expect files to be loaded in a specific order. 

It's simply a list of filenames without extensions when it's used in the `Order` field
```
filename_1
filename_3
filename_4
filename_2
```

But when it's used like this:

```lua
root.Vfs.Mounts["movie"] = {root.BasePaths.RootPatchesDir .. "/{your_patch}/gamedata/{gamekey}/movie.cls"};
```

2 things are expected:
- Folder that contains files has the same name as the file, here it's "movie"
- Filenames in the file should have extensions

```
filename_1.mp4
filename_3.mp4
filename_4.mp4
filename_2.mp4
```

## Subtitles

It's required to have `root.Subtitle` object for engine to acknowledge subtitle mapping

It's recommended to have a separate `subtitles.lua` file for the config and include it in the `patch.lua`


Here are a couple of examples.

When game has external video files

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/english/profiles/cclcc/subtitle.lua#L4-L27

When game has videos inside an archive CPK/MPK, instead of filenames you need to use id/index of a file in the archive

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/english/profiles/chlcc/subtitle.lua#L4-L27


You can also subtitle insert songs, same principle as with the movies, but field used is `bgm` (bgms usually stored in the archive)

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/english/profiles/chlcc/subtitle.lua#L221-L231

## Achievement Mapping

It's required to have `root.AchievementData` object for engine to acknowledge achievements.

It's recommended to have a separate `achievementsystem.lua` file for the config and include it in the `patch.lua`

Order/indices of achievements should correspond to their order/indices that are used in the game scripts. You can use `achievementsystem.lua` from existing patches as a base, or cross reference against `SetAchievement` IDs in scripts when working with new unsupported games. Some games might have achievement logic hardcoded in the binary, so do your own research.

Achievements support:
- Name and description
- Hidden/secret status
- Rarity (from bronze to platinum)
- Icon

All those features are present in the example:

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/japanese/profiles/cclcc/achievementsystem.lua#L1-L40

## Button Prompts

Some Sprites in the UI are rendered with special call that supports overlaying original sprite with universal gamepad or keyboard prompts. (The sprite needs to be declared as a ButtonPrompt class in Impacto for this)


Approach in the example uses additional spritesheet that has empty UI elements that will have button prompts:

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/english/profiles/cclcc/sprites.lua#L8-L12

Config `buttonprompt.lua` overrides existing Sprites that were defined in the default game profile. New Sprite configs include Icons field that describes what Buttons are placed at what positions

Example:

https://github.com/CommitteeOfZero/impacto-patch/blob/e4e55a393eaecf2c50a60048e8c99531df02ac55/patches/english/profiles/cclcc/buttonprompt.lua#L1-L185

Universal button icons used in Impacto:
- [Keyboard & Mouse](https://github.com/CommitteeOfZero/impacto/blob/master/resources/common/keyboard_glyphs.png)
- [Gamepad](https://github.com/CommitteeOfZero/impacto/blob/master/resources/common/controller_glyphs.png)

To enable the feature you also need to set the patch flag in the profiles

```lua
root.Patch.UniversalButtonIcons = true;
```

## Make a patch visible for the Impacto (Subject To Change)

1. Add your patch to the `gamedefinitions.lua` to the target game (CCLCC PS4 in this example)

```lua
cclcc = {
  Name = "CHAOS;CHILD Love Chu☆Chu!! (PS4)",
  LauncherOrderId = 3,
  LauncherTheme = 0xFF7698,
  GameProfile = root.BasePaths.RootProfilesDir .. "/cclcc/game.lua",
  Patch = {
    English = root.BasePaths.RootPatchesDir .. "/english/profiles/cclcc/patch.lua",         -- don't forget to add a "," to the previous entry if there's none
    YourPatch = root.BasePaths.RootPatchesDir .. "/{your_patch}/profiles/{gamekey}/patch.lua" -- like this, "YourPatch" will be displayed in the Impacto startup overlay
  }
},
```

2. Put your game files to the `RootPatchesDir`

- Your `lua` files go to the `{RootPatchesDir}/{your_patch}/profiles/{gamekey}/`
- Your assets go to the `{RootPatchesDir}/{your_patch}/gamedata/{gamekey}/`

## Other Recommendations

1. Use Impacto installed with a DiracSea installer

2. If you're doing translation patch that alters in-game text, it is recommended to update `SaveFilePath`, so the game has separate saves for different languages to prevent possible cross-language errors like loading on a different line.

```lua
root.SaveData.SaveFilePath = root.BasePaths.RootSavesDir .. "/{gamename}/{lang}/SAVEDATA.DAT";
```
Also, some games might have split save data like CCLCC Switch, so check with the default profiles
```lua
root.SaveData.SaveFilePath = root.BasePaths.RootSavesDir .. "/cclcc-switch/jpn/SAVEDATA_CC.DAT";
root.SaveData.SystemDataPath = root.BasePaths.RootSavesDir .. "/cclcc-switch/jpn/SYSTEMDATA_CC.DAT";
root.SaveData.QuickDataPath = root.BasePaths.RootSavesDir .. "/cclcc-switch/jpn/MDATA_CC.DAT";
```
