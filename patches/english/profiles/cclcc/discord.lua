local scenes = {
    { Name = "Prologue: Superfluous", Scripts = { "CLAA01", "CLAA02" } },
    { Name = "Common: The Newspaper Club Has an Issue!", Scripts = { "CLAA03", "CLAA04", "CLAA05", "CLAA06", "CLZZ99" } },
    {
        Name = "Arimura Hinae Route: You Really Are a Total Sap, Senpai",
        Scripts = {
            "CLAH01", "CLAH02", "CLAH03", "CLAH04", "CLAH05", "CLAH06",
            "CLAH07", "CLAH08", "CLAH09", "CLAH10", "CLAH11",
        },
    },
    { Name = "Arimura Hinae Route: Shouting Love at the Heart of the Crossing", Scripts = { "CLAH12" } },
    { Name = "Arimura Hinae Route: I’m Never Gonna Let You Go", Scripts = { "CLAH13" } },
    {
        Name = "Kazuki Hana Route: A Mysterious Email",
        Scripts = {
            "CLKA01", "CLKA02", "CLKA03", "CLKA04", "CLKA05", "CLKA06",
            "CLKA07", "CLKA08", "CLKA09", "CLKA10", "CLKA11",
        },
    },
    { Name = "Kazuki Hana Route: ...I Wanted Us to Match, Maybe", Scripts = { "CLKA12" } },
    {
        Name = "Kurusu Nono Route: Schoolwide Romance Ban",
        Scripts = {
            "CLKN01", "CLKN02", "CLKN03", "CLKN04", "CLKN05", "CLKN06",
            "CLKN07", "CLKN08", "CLKN09", "CLKN10", "CLKN11", "CLKN12",
            "CLKN13", "CLKN14", "CLKN15", "CLKN16",
        },
    },
    { Name = "Kurusu Nono Route: Someday", Scripts = { "CLKN17" } },
    { Name = "Kurusu Nono Route: As I Am", Scripts = { "CLKN18" } },
    { Name = "Onoe Serika Route: Serika’s Feelings", Scripts = { "CLSE01", "CLSE02", "CLSE03", "CLSE04", "CLSE05" } },
    { Name = "Onoe Serika Route: About Love or Romance", Scripts = { "CLSE06" } },
    {
        Name = "Yui & Yuto Route: The Mille-Feuille Duo",
        Scripts = {
            "CLYU01", "CLYU02", "CLYU03", "CLYU04", "CLYU05", "CLYU06",
            "CLYU07", "CLYU08", "CLYU09", "CLYU10", "CLYU11", "CLYU12",
            "CLYU13", "CLYU14", "CLYU15", "CLYU16", "CLYU17", "CLYU18",
            "CLYU19", "CLYU20",
        },
    },
    { Name = "Yui & Yuto Route: I Wanna Be a Normal Girl Again!", Scripts = { "CLYU21" } },
    { Name = "Yui & Yuto Route: I Love You", Scripts = { "CLYU22" } },
    { Name = "Intermission: The Mysterious Stickers", Scripts = { "CLZZ01" } },
    { Name = "Intermission: Miyashiro Takuru’s Wish", Scripts = { "CLZZ02" } },
    { Name = "Intermission: An Altered World", Scripts = { "CLZZ03" } },
    { Name = "Intermission: Her Choice", Scripts = { "CLZZ04" } },
    { Name = "Intermission: DI-sword", Scripts = { "CLZZ05" } },
    { Name = "Epilogue: Onoe Serika’s Dream", Scripts = { "CLZZ06" } },
};

local sceneNames = {};
for _, scene in ipairs(scenes) do
    for _, script in ipairs(scene.Scripts) do
        sceneNames[script] = scene.Name;
    end
end

root.Discord = {
    MenuText = "In the menus",
    GameText = "In game",
    SceneNames = sceneNames,
};
